import T.Fast10.C0.Root0
import T.Fast10.C1.Root1
import T.Fast10.C2.Root2
import T.Fast10.C3.Root3
import T.Fast10.C4.Root4
import T.Fast10.C5.Root5
import T.Fast10.C6.Root6
import T.Fast10.C7.Root7
import T.Fast10.C8.Root8
import T.Fast10.C9.Root9
import T.Fast10.C10.Root10

set_option maxRecDepth 16384
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10.Fast
open Malfatti MelissenBridge.Polygon
theorem exhaustAll {T : Triangle} {B : ℝ} (sol : book.done (Solved 10 T B)) : ∀ k ≤ 10, Safe 10 (Exclude.Reduced 10 T B) (Polygon.begin k) := by
  intro k bound
  have h : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7 ∨ k = 8 ∨ k = 9 ∨ k = 10 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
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
  · exact enter10 sol
end MelissenBridge.Graphs.C10.Fast
