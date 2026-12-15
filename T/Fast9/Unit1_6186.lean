import T.Fast9.Unit1_6184

set_option maxRecDepth 16384
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9.Fast
open Malfatti MelissenBridge.Polygon
def f1_128 : Front := ⟨5,[⟨4,[5,6],7⟩],332310960385787011009199166170595328⟩
private def tab1_128 : Lookup := piece6184
private theorem ok1_128 : allBelow 9 (fun u => find u tab1_128) 4 f1_128 = true := by decide +kernel
theorem joint1_128 {T : Triangle} {B : ℝ} (sol : book.done (Solved 9 T B)) : Safe 9 (Target 9 T B) f1_128 := by
  have h : invariant (Safe 9 (Target 9 T B)) tab1_128 := (part6184 sol)
  exact outer h ok1_128
def z6184 : Front := ⟨4,[],3961439558042783247401100509184⟩
private theorem v6184 : MelissenBridge.Tour.run 9 book 0x0 10 z6184 = true := by decide +kernel
def f1_129 : Front := ⟨4,[],3961439558042783247401100509184⟩
private def tab1_129 : Lookup := (.leaf z6184)
private theorem ok1_129 : allBelow 9 (fun u => find u tab1_129) 0 f1_129 = true := by decide +kernel
theorem joint1_129 {T : Triangle} {B : ℝ} (sol : book.done (Solved 9 T B)) : Safe 9 (Target 9 T B) f1_129 := by
  have h : invariant (Safe 9 (Target 9 T B)) tab1_129 := (MelissenBridge.Tour.done (by decide) sol v6184)
  exact outer h ok1_129
end MelissenBridge.Graphs.C9.Fast
