import T.Tab9.C7.Page461506
import T.Tab9.C7.Page461542
import T.Tab9.C7.Page461575
import T.Tab9.C7.Page461609
import T.Tab9.C7.Page461646
import T.Tab9.C7.Page461700
import T.Tab9.C7.Page461747
import T.Tab9.C7.Page461790
import T.Tab9.C7.Page461840
import T.Tab9.C7.Page461878
import T.Tab9.C7.Page461923
import T.Tab9.C7.Page461964
import T.Tab9.C7.Page462002
import T.Tab9.C7.Page462032
import T.Tab9.C7.Page462064
import T.Tab9.C7.Page462095

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub461506 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub461506.done (Solved 9 T B) :=
  (Book.pair 461840 (Book.pair 461646 (Book.pair 461575 (Book.pair 461542 (okPart461506 o pay) (okPart461542 o pay)) (Book.pair 461609 (okPart461575 o pay) (okPart461609 o pay))) (Book.pair 461747 (Book.pair 461700 (okPart461646 o pay) (okPart461700 o pay)) (Book.pair 461790 (okPart461747 o pay) (okPart461790 o pay)))) (Book.pair 462002 (Book.pair 461923 (Book.pair 461878 (okPart461840 o pay) (okPart461878 o pay)) (Book.pair 461964 (okPart461923 o pay) (okPart461964 o pay))) (Book.pair 462064 (Book.pair 462032 (okPart462002 o pay) (okPart462032 o pay)) (Book.pair 462095 (okPart462064 o pay) (okPart462095 o pay)))))

end MelissenBridge.Graphs.C9
