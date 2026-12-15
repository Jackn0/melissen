import T.Fast9.Unit2_14770

set_option maxRecDepth 16384
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9.Fast
open Malfatti MelissenBridge.Polygon
def f2_194 : Front := ⟨5,[⟨4,[5,6],7⟩],332311435757179966680635109539840000⟩
private def tab2_194 : Lookup := piece14770
private theorem ok2_194 : allBelow 9 (fun u => find u tab2_194) 4 f2_194 = true := by decide +kernel
theorem joint2_194 {T : Triangle} {B : ℝ} (sol : book.done (Solved 9 T B)) : Safe 9 (Target 9 T B) f2_194 := by
  have h : invariant (Safe 9 (Target 9 T B)) tab2_194 := (part14770 sol)
  exact outer h ok2_194
def z14770 : Front := ⟨4,[],4436810950998454683344469753856⟩
private theorem v14770 : MelissenBridge.Tour.run 9 book 0x0 10 z14770 = true := by decide +kernel
def f2_195 : Front := ⟨4,[],4436810950998454683344469753856⟩
private def tab2_195 : Lookup := (.leaf z14770)
private theorem ok2_195 : allBelow 9 (fun u => find u tab2_195) 0 f2_195 = true := by decide +kernel
theorem joint2_195 {T : Triangle} {B : ℝ} (sol : book.done (Solved 9 T B)) : Safe 9 (Target 9 T B) f2_195 := by
  have h : invariant (Safe 9 (Target 9 T B)) tab2_195 := (MelissenBridge.Tour.done (by decide) sol v14770)
  exact outer h ok2_195
end MelissenBridge.Graphs.C9.Fast
