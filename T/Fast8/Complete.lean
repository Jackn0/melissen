import T.Fast8.Root0
import T.Fast8.Root1
import T.Fast8.Root2
import T.Fast8.Root3
import T.Fast8.Root4
import T.Fast8.Root5
import T.Fast8.Root6
import T.Fast8.Root7
import T.Fast8.Root8

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8.Fast
open Malfatti MelissenBridge.Polygon
theorem exhaustAll {T : Triangle} {B : ℝ} (sol : book.done (Solved 8 T B)) (P : Packing T 8) (o : P.RigidOptimal) : P.area ≤ B := by
  apply Polygon.exhaust (by decide) _ P o
  intro k bound
  have h : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7 ∨ k = 8 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact enter0 sol
  · exact enter1 sol
  · exact enter2 sol
  · exact enter3 sol
  · exact enter4 sol
  · exact enter5 sol
  · exact enter6 sol
  · exact enter7 sol
  · exact enter8 sol
end MelissenBridge.Graphs.C8.Fast
