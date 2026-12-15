import Lean.Replay

/- A worker for ordinary, non-module Lean files. This runs as a standalone utility.
It is never imported into a theorem. The kernel entry point is the one used in
LeanChecker.lean. Batch a dependency-ordered list to amortize importing Mathlib.
Each target must be absent from the initial environment, must have no axiom,
unsafe or partial declarations, and must have all of its imports available. -/
open Lean

def loadOne (k : Lean.Kernel.Environment) (loaded : NameSet) (m : Name) :
    IO Kernel.Environment := do
  if loaded.contains m then throw <| IO.userError s!"preloaded {m}"
  let f ← findOLean m
  if (← (OLeanLevel.server.adjustFileName f).pathExists) ||
      (← (OLeanLevel.private.adjustFileName f).pathExists) then
    throw <| IO.userError s!"unexpected companion file at {f}"
  let (data, _) ← readModuleData f
  if data.isModule then throw <| IO.userError s!"module object at {f}"
  for dep in data.imports do
    unless loaded.contains dep.module do
      throw <| IO.userError s!"{m} imports missing {dep.module}"
  if data.constants.size != data.constNames.size then throw <| IO.userError "name count"
  let mut terms : Std.HashMap Name ConstantInfo := {}
  for n in data.constNames, c in data.constants do
    if n != c.name || c.isUnsafe || c.isPartial || c.isAxiom then
      throw <| IO.userError s!"unacceptable constant {m} {n}"
    if terms.contains n || (k.find? n).isSome then
      throw <| IO.userError s!"repeated constant {m} {n}"
    terms := terms.insert n c
  let start ← IO.monoMsNow
  let r ← k.replay terms
  for n in data.constNames do
    if (r.find? n).isNone then throw <| IO.userError s!"missing constant {m} {n}"
  IO.println s!"checked {m} {terms.size} {(← IO.monoMsNow)-start}"
  (← IO.getStdout).flush
  return r

def main (args : List String) : IO Unit := do
  initSearchPath (← findSysroot)
  let (initial, rest) := args.span (fun a => a != "--")
  if initial.isEmpty || rest.tail.isEmpty then throw <| IO.userError "no tasks"
  let env ← importModules (initial.toArray.map fun s => { module := s.toName }) {} 0
  let mut ready : NameSet := {}
  for m in env.header.moduleNames do ready := ready.insert m
  let mut k := env.toKernelEnv
  for a in rest.tail do
    k ← loadOne k ready a.toName
    ready := ready.insert a.toName
  IO.println s!"success {rest.tail.length}"
