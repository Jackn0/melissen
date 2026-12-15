import T.Tab10.C4.Page269322
import T.Tab10.C4.Page269366
import T.Tab10.C4.Page269397
import T.Tab10.C4.Page269436
import T.Tab10.C4.Page269472
import T.Tab10.C4.Page269509
import T.Tab10.C4.Page269545
import T.Tab10.C4.Page269564
import T.Tab10.C4.Page269597
import T.Tab10.C4.Page269627
import T.Tab10.C4.Page269674
import T.Tab10.C4.Page269731
import T.Tab10.C4.Page269796
import T.Tab10.C4.Page269842
import T.Tab10.C4.Page269900
import T.Tab10.C4.Page269943

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub269322 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub269322.done (Solved 10 T B) :=
  (Book.pair 269597 (Book.pair 269472 (Book.pair 269397 (Book.pair 269366 (okPart269322 o pay) (okPart269366 o pay)) (Book.pair 269436 (okPart269397 o pay) (okPart269436 o pay))) (Book.pair 269545 (Book.pair 269509 (okPart269472 o pay) (okPart269509 o pay)) (Book.pair 269564 (okPart269545 o pay) (okPart269564 o pay)))) (Book.pair 269796 (Book.pair 269674 (Book.pair 269627 (okPart269597 o pay) (okPart269627 o pay)) (Book.pair 269731 (okPart269674 o pay) (okPart269731 o pay))) (Book.pair 269900 (Book.pair 269842 (okPart269796 o pay) (okPart269842 o pay)) (Book.pair 269943 (okPart269900 o pay) (okPart269943 o pay)))))

end MelissenBridge.Graphs.C10
