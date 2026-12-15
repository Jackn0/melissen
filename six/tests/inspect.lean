import Independent.Positive
import Lean

/-!
Based on Bence Hervay, malfatti/lean/scripts/Audit.lean, commit 30eb1dc.
Apache-2.0. Adapted to inspect the installed dependencies of Independent.Positive
and to allow only Independent.Statement as a project dependency of the
indexed theorem *statement*. This file is outside the proof imports.
-/
open Lean Elab Command

namespace SixInspection

def own : List Name := [`Six, `Bridge, `Independent, `Modules, `Results, `Definitions]
def stdLibs : List Name :=
  [`Mathlib, `Init, `Std, `Lean, `Batteries, `Aesop, `Qq, `Plausible, `ProofWidgets, `ImportGraph,
    `LeanSearchClient]

def moduleOf (env : Environment) (n : Name) : Name :=
  match env.getModuleIdxFor? n with
  | some i => env.header.moduleNames[i.toNat]!
  | none => `_unknown

def uses (ci : ConstantInfo) : Array Name :=
  let refs := ci.type.getUsedConstants ++ ((ci.value? true).map (·.getUsedConstants)).getD #[]
  match ci with
  | .inductInfo d => refs ++ d.ctors.toArray
  | _ => refs

elab "#inspectSix" : command => do
  let env ← getEnv
  let mut issues : Array String := #[]
  let mut counts : Std.HashMap Name Nat := {}
  let mut aux : Array Name := #[]
  for (name,c) in env.constants.map₁.toList do
    let m := moduleOf env name
    let root := m.getRoot
    unless own.contains root do continue
    counts := counts.insert root (counts.getD root 0 + 1)
    match c with
    | .axiomInfo _ => issues := issues.push s!"axiom {name}"
    | .opaqueInfo _ => issues := issues.push s!"opaque {name}"
    | .quotInfo _ => issues := issues.push s!"quot {name}"
    | _ => pure ()
    if c.isUnsafe || c.isPartial then
      if name.components.getLast? == some `_unsafe_rec && !c.isUnsafe then
        aux := aux.push name
      else
        issues := issues.push s!"unsafe/partial {name}"
    if (Compiler.getImplementedBy? env name).isSome then issues := issues.push s!"implemented_by {name}"
    if isExtern env name then issues := issues.push s!"extern {name}"
    if m == `Independent.Statement then
      for ref in uses c do
        let dep := moduleOf env ref
        unless stdLibs.contains dep.getRoot || dep == `Independent.Statement do
          issues := issues.push s!"unexpected dependency {ref} in {name} from {dep}"
  let n := `IndexedPacking.checked
  let some ci := env.find? n | throwError "missing indexed theorem"
  unless ci.isTheorem do throwError "wrong declaration kind"
  let axs ← liftCoreM <| collectAxioms n
  for a in axs do
    unless [``propext,``Classical.choice,``Quot.sound].contains a do
      issues := issues.push s!"nonstandard axiom {a}"
  let mut todo := ci.type.getUsedConstants.toList
  let mut seen : NameSet := {}
  let mut via : Array Name := #[]
  while !todo.isEmpty do
    let c := todo.head!
    todo := todo.tail!
    if seen.contains c then continue
    seen := seen.insert c
    let m := moduleOf env c
    if stdLibs.contains m.getRoot then continue
    if m == `Independent.Statement then
      via := via.push c
      if let some ref := env.find? c then todo := todo ++ (uses ref).toList
    else
      issues := issues.push s!"theorem statement uses {c} in {m}"
  -- Inspect project declarations (including theorem bodies) used transitively by the three results.
  let roots : List Name := [`IndexedPacking.positive_result,
    `MelissenBridge.PlaneProblem.melissen_through_six, `MelissenBridge.PlaneProblem.exact_area]
  let mut queue := roots
  let mut used : NameSet := {}
  let mut reached : Nat := 0
  for r in roots do
    let some result := env.find? r | throwError "missing result {r}"
    unless result.isTheorem do throwError "result {r} is not a theorem"
    for a in ← liftCoreM <| collectAxioms r do
      unless [``propext,``Classical.choice,``Quot.sound].contains a do
        issues := issues.push s!"nonstandard axiom {a} in {r}"
  while !queue.isEmpty do
    let hit := queue.head!
    queue := queue.tail!
    if used.contains hit then continue
    used := used.insert hit
    let m := moduleOf env hit
    if stdLibs.contains m.getRoot then continue
    unless own.contains m.getRoot do
      issues := issues.push s!"unknown proof dependency {hit} from {m}"
      continue
    reached := reached + 1
    if let some ref := env.find? hit then
      if ref.isPartial || ref.isUnsafe then issues := issues.push s!"unsafe dependency {hit}"
      queue := (uses ref).toList ++ queue
    else issues := issues.push s!"missing dependency {hit}"
  logInfo m!"non-library declarations reached from public results {reached}"
  for lib in own do
    logInfo m!"{lib} declarations {counts.getD lib 0}"
  logInfo m!"compiler auxiliary functions {aux}"
  logInfo m!"indexed statement dependencies {via}"
  logInfo m!"indexed theorem axioms {axs}"
  unless issues.isEmpty do throwError m!"inspection failed {issues}"
  logInfo "inspection passed"

end SixInspection

#inspectSix
#print axioms IndexedPacking.checked
#print axioms IndexedPacking.indexed_equivalence
#print axioms MelissenBridge.PlaneProblem.melissen_through_six
#print axioms MelissenBridge.PlaneProblem.exact_area
#print axioms IndexedPacking.strictly_positive
#print axioms IndexedPacking.unique_radii
#print axioms IndexedPacking.nonincreasing
#print axioms IndexedPacking.positive_result
