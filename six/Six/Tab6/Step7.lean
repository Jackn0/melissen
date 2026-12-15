import Six.Tab6.Data6
import Six.Tab6.Data7

set_option maxRecDepth 4096
set_option maxHeartbeats 4000000
namespace MelissenBridge.Coding.Tab6
variable {p : ℕ → Prop}
private theorem vb7_0 : Tree.all (Tree.check 6 tab6) b7_0 = true := by decide +kernel
private theorem vb7_1 : Tree.all (Tree.check 6 tab6) b7_1 = true := by decide +kernel
private theorem vb7_2 : Tree.all (Tree.check 6 tab6) b7_2 = true := by decide +kernel
private theorem vb7_3 : Tree.all (Tree.check 6 tab6) b7_3 = true := by decide +kernel
private theorem vb7_4 : Tree.all (Tree.check 6 tab6) b7_4 = true := by decide +kernel
private theorem vb7_5 : Tree.all (Tree.check 6 tab6) b7_5 = true := by decide +kernel
private theorem vb7_6 : Tree.all (Tree.check 6 tab6) b7_6 = true := by decide +kernel
private theorem vb7_7 : Tree.all (Tree.check 6 tab6) b7_7 = true := by decide +kernel
private theorem vb7_8 : Tree.all (Tree.check 6 tab6) b7_8 = true := by decide +kernel
private theorem vb7_9 : Tree.all (Tree.check 6 tab6) b7_9 = true := by decide +kernel
theorem step7 (h : Tree.every (Safe 6 p) tab6) : Tree.every (Safe 6 p) tab7 :=
  (Tree.combine 124618927579606304367718394599833600 (Tree.combine 3327611840040135829238390456320 (Tree.combine 1901498870135832372385062846464 (Tree.layer h vb7_0) (Tree.layer h vb7_1)) (Tree.combine 4436806115239836555548005761024 (Tree.layer h vb7_2) (Tree.combine 93464512609141872027214837809414144 (Tree.layer h vb7_3) (Tree.layer h vb7_4)))) (Tree.combine 249233418365186700883129727686017024 (Tree.combine 207693458916732869987017225146466304 (Tree.layer h vb7_5) (Tree.layer h vb7_6)) (Tree.combine 373846324581472183012590144112820224 (Tree.layer h vb7_7) (Tree.combine 415387551658765632725835989292941312 (Tree.layer h vb7_8) (Tree.layer h vb7_9)))))
theorem root7 (h : Tree.every (Safe 6 p) tab7) : Safe 6 p (start 5) :=
  Tree.found h (by decide +kernel)

end MelissenBridge.Coding.Tab6
