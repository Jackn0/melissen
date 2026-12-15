import Six.Tab5.Data4
import Six.Tab5.Data5

set_option maxRecDepth 4096
set_option maxHeartbeats 4000000
namespace MelissenBridge.Coding.Tab5
variable {p : ℕ → Prop}
private theorem vb5_0 : Tree.all (Tree.check 5 tab4) b5_0 = true := by decide +kernel
private theorem vb5_1 : Tree.all (Tree.check 5 tab4) b5_1 = true := by decide +kernel
private theorem vb5_2 : Tree.all (Tree.check 5 tab4) b5_2 = true := by decide +kernel
private theorem vb5_3 : Tree.all (Tree.check 5 tab4) b5_3 = true := by decide +kernel
private theorem vb5_4 : Tree.all (Tree.check 5 tab4) b5_4 = true := by decide +kernel
private theorem vb5_5 : Tree.all (Tree.check 5 tab4) b5_5 = true := by decide +kernel
private theorem vb5_6 : Tree.all (Tree.check 5 tab4) b5_6 = true := by decide +kernel
private theorem vb5_7 : Tree.all (Tree.check 5 tab4) b5_7 = true := by decide +kernel
private theorem vb5_8 : Tree.all (Tree.check 5 tab4) b5_8 = true := by decide +kernel
private theorem vb5_9 : Tree.all (Tree.check 5 tab4) b5_9 = true := by decide +kernel
theorem step5 (h : Tree.every (Safe 5 p) tab4) : Tree.every (Safe 5 p) tab5 :=
  (Tree.combine 124618927579606304367718394599833600 (Tree.combine 3327611840040135829238390456320 (Tree.combine 1901498870135832372385062846464 (Tree.layer h vb5_0) (Tree.layer h vb5_1)) (Tree.combine 4436806115239836555548005761024 (Tree.layer h vb5_2) (Tree.combine 93464512609141872027214837809414144 (Tree.layer h vb5_3) (Tree.layer h vb5_4)))) (Tree.combine 249233418365186700883129727686017024 (Tree.combine 207693458916732869987017225146466304 (Tree.layer h vb5_5) (Tree.layer h vb5_6)) (Tree.combine 373846324581472183012590144112820224 (Tree.layer h vb5_7) (Tree.combine 415387551658765632725835989292941312 (Tree.layer h vb5_8) (Tree.layer h vb5_9)))))
theorem root5 (h : Tree.every (Safe 5 p) tab5) : Safe 5 p (start 5) :=
  Tree.found h (by decide +kernel)

end MelissenBridge.Coding.Tab5
