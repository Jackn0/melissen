import Six.Tab5.Complete
import Six.Tab5.Check0

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C5
open Malfatti Coding Coding.Tab5
theorem exhaustive {T : Triangle} {B : ℝ} (sol : book.done (Solved 5 T B))
    (P : Packing T 5) (O : P.RigidOptimal) : P.area ≤ B := by
  have covered : tab0.every (Safe 5 (Target 5 T B)) :=
    (Tree.combine 508848419750671036264535293012475904 (Tree.combine 363465692255603297945111052458917888 (Tree.combine 259617615935399247953587033935446016 (Tree.combine 145387322735747360377772782848573440 (reduce_guide (by decide) sol proof0) (Tree.combine 218077577285379123251269139972489216 (reduce_guide (by decide) sol proof1) (reduce_guide (by decide) sol proof2))) (Tree.combine 290771397096279509601785553004527616 (reduce_guide (by decide) sol proof3) (Tree.combine 347886662530491243852192126647402496 (reduce_guide (by decide) sol proof4) (reduce_guide (by decide) sol proof5)))) (Tree.combine 436157214469133583743671319511695360 (Tree.combine 394618047304722691789931789632405504 (reduce_guide (by decide) sol proof6) (Tree.combine 425770085453281360560524739215360000 (reduce_guide (by decide) sol proof7) (reduce_guide (by decide) sol proof8))) (Tree.combine 456926560364433607617619984952328192 (reduce_guide (by decide) sol proof9) (Tree.combine 477693054027749249128502868853129216 (reduce_guide (by decide) sol proof10) (reduce_guide (by decide) sol proof11))))) (Tree.combine 581542001874666028182809667063250944 (Tree.combine 540003468550062378625890509341589504 (Tree.combine 519233171928901367987934818375565312 (reduce_guide (by decide) sol proof12) (Tree.combine 529618241002856924421851375388852224 (reduce_guide (by decide) sol proof13) (reduce_guide (by decide) sol proof14))) (Tree.combine 560770279124819151374509138243485696 (reduce_guide (by decide) sol proof15) (Tree.combine 571157091237692687163734230342565888 (reduce_guide (by decide) sol proof16) (reduce_guide (by decide) sol proof17)))) (Tree.combine 623079109089926495555446587806187520 (Tree.combine 591926278666996312845578822716751872 (reduce_guide (by decide) sol proof18) (Tree.combine 612693723087604975535835043359358976 (reduce_guide (by decide) sol proof19) (reduce_guide (by decide) sol proof20))) (Tree.combine 633463385879839057706757951030558720 (reduce_guide (by decide) sol proof21) (Tree.combine 654230354935099301589368055676272640 (reduce_guide (by decide) sol proof22) (reduce_guide (by decide) sol proof23))))))
  exact classify (by decide) O fun _ r => complete covered r

end MelissenBridge.Graphs.C5
