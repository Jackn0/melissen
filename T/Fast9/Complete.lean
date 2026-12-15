import T.Fast9.Root0
import T.Fast9.Root1
import T.Fast9.Root2
import T.Fast9.Root3
import T.Fast9.Root4
import T.Fast9.Root5
import T.Fast9.Root6
import T.Fast9.Root7
import T.Fast9.Root8
import T.Fast9.Root9

set_option maxRecDepth 16384
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9.Fast
open Malfatti MelissenBridge.Polygon
theorem exhaustAll {T : Triangle} {B : ℝ} (sol : book.done (Solved 9 T B)) (P : Packing T 9) (o : P.RigidOptimal) : P.area ≤ B := by
  apply Polygon.exhaust (by decide) _ P o
  intro k bound
  have h : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7 ∨ k = 8 ∨ k = 9 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact enter0 sol
  · exact enter1 sol
  · exact enter2 sol
  · exact enter3 sol
  · exact enter4 sol
  · exact enter5 sol
  · exact enter6 sol
  · exact enter7 sol
  · exact enter8 sol
  · exact enter9 sol
end MelissenBridge.Graphs.C9.Fast
