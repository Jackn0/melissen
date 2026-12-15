import T.NineGlobal
import Lean

/-!
Based on Bence Hervay, malfatti/lean/scripts/Audit.lean, commit 30eb1dc.
Apache-2.0. Adapted to inspect the installed dependencies of T.NineGlobal
and to allow only T.Question and Independent.Statement as a project dependency of the
indexed theorem *statement*. This file is outside the proof imports.
-/
open Lean Elab Command

namespace PrefixInspection

def own : List Name := [`T, `Six, `Bridge, `Independent, `Modules, `Results, `Definitions]
def stdLibs : List Name :=
  [`Mathlib, `Init, `Std, `Lean, `Batteries, `Aesop, `Qq, `Plausible, `ProofWidgets, `ImportGraph,
    `LeanSearchClient]

def moduleOf (env : Environment) (names : Array Name) (n : Name) : Name :=
  match env.getModuleIdxFor? n with
  | some i => names[i.toNat]!
  | none => `_unknown

def uses (ci : ConstantInfo) : Array Name :=
  let refs := ci.type.getUsedConstants ++ ((ci.value? true).map (·.getUsedConstants)).getD #[]
  match ci with
  | .inductInfo d => refs ++ d.ctors.toArray
  | _ => refs

set_option maxHeartbeats 0

elab "#inspectPrefix" : command => do
  let env ← getEnv
  let mut issues : Array String := #[]
  let mut counts : Std.HashMap Name Nat := {}
  let mut aux : Array Name := #[]
  let names := env.header.moduleNames
  for m in names, data in env.header.moduleData do
    let root := m.getRoot
    unless own.contains root do continue
    for c in data.constants do
      let name := c.name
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
      if m == `Independent.Statement || m == `T.Question then
        for ref in uses c do
          let dep := moduleOf env names ref
          unless stdLibs.contains dep.getRoot || dep == `Independent.Statement || (dep == `T.Question && m == `T.Question) do
            issues := issues.push s!"unexpected dependency {ref} in {name} from {dep}"
  let n := `IndexedPacking.certified_nine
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
    let m := moduleOf env names c
    if stdLibs.contains m.getRoot then continue
    if m == `Independent.Statement || m == `T.Question then
      via := via.push c
      if let some ref := env.find? c then todo := todo ++ (uses ref).toList
    else
      issues := issues.push s!"theorem statement uses {c} in {m}"
  let roots : List Name := [n, `IndexedPacking.checked, `IndexedPacking.all_continue,
    `IndexedPacking.all_reachable]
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
    let m := moduleOf env names hit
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
  logInfo m!"compiler auxiliaries {aux.size}"
  logInfo m!"indexed statement dependencies {via}"
  logInfo m!"indexed theorem axioms {axs}"
  unless issues.isEmpty do throwError m!"inspection failed {issues}"
  logInfo "inspection passed"

end PrefixInspection
#inspectPrefix
#print axioms IndexedPacking.certified_nine

namespace IndexedPacking
example : (∀ A B C : Point, AffineIndependent ℝ ![A,B,C] →
      ∀ n : ℕ, ∃ c : Fin n → Point, ∃ r : Fin n → ℝ, Rule A B C c r ∧ (∀ i, 0 < r i)) ∧
    (∀ A B C : Point, AffineIndependent ℝ ![A,B,C] →
      ∀ n : ℕ, ∀ c : Fin n → Point, ∀ r : Fin n → ℝ, Rule A B C c r →
      ∃ d : Fin (n+1) → Point, ∃ s : Fin (n+1) → ℝ, Rule A B C d s ∧
        (∀ i, 0 < s i) ∧ (∀ i : Fin n, d i.castSucc = c i ∧ s i.castSucc = r i)) ∧
    (∀ A B C : Point, AffineIndependent ℝ ![A,B,C] →
      ∀ n : ℕ, 1 ≤ n → n ≤ 9 → Claim A B C n) :=
  certified_nine
end IndexedPacking
