import T.Fast9.Unit3_23975

set_option maxRecDepth 16384
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9.Fast
open Malfatti MelissenBridge.Polygon
def f3_214 : Front := ⟨5,[⟨3,[4,6],7⟩],332309217362584901287621197016596480⟩
private def tab3_214 : Lookup := piece23975
private theorem ok3_214 : allBelow 9 (fun u => find u tab3_214) 4 f3_214 = true := by decide +kernel
theorem joint3_214 {T : Triangle} {B : ℝ} (sol : book.done (Solved 9 T B)) : Safe 9 (Target 9 T B) f3_214 := by
  have h : invariant (Safe 9 (Target 9 T B)) tab3_214 := (part23975 sol)
  exact outer h ok3_214
def z23975 : Front := ⟨4,[],2218416355933061669431946510336⟩
private theorem v23975 : MelissenBridge.Tour.run 9 book 0x0 10 z23975 = true := by decide +kernel
def f3_215 : Front := ⟨4,[],2218416355933061669431946510336⟩
private def tab3_215 : Lookup := (.leaf z23975)
private theorem ok3_215 : allBelow 9 (fun u => find u tab3_215) 0 f3_215 = true := by decide +kernel
theorem joint3_215 {T : Triangle} {B : ℝ} (sol : book.done (Solved 9 T B)) : Safe 9 (Target 9 T B) f3_215 := by
  have h : invariant (Safe 9 (Target 9 T B)) tab3_215 := (MelissenBridge.Tour.done (by decide) sol v23975)
  exact outer h ok3_215
end MelissenBridge.Graphs.C9.Fast
