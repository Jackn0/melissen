import T.Tab9.C2.Page143205
import T.Tab9.C2.Page143255
import T.Tab9.C2.Page143298
import T.Tab9.C2.Page143338
import T.Tab9.C2.Page143369
import T.Tab9.C2.Page143410
import T.Tab9.C2.Page143447
import T.Tab9.C2.Page143483
import T.Tab9.C2.Page143510
import T.Tab9.C2.Page143542
import T.Tab9.C2.Page143571
import T.Tab9.C2.Page143616
import T.Tab9.C2.Page143648
import T.Tab9.C2.Page143693
import T.Tab9.C2.Page143723
import T.Tab9.C2.Page143786

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub143205 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub143205.done (Solved 9 T B) :=
  (Book.pair 143510 (Book.pair 143369 (Book.pair 143298 (Book.pair 143255 (okPart143205 o pay) (okPart143255 o pay)) (Book.pair 143338 (okPart143298 o pay) (okPart143338 o pay))) (Book.pair 143447 (Book.pair 143410 (okPart143369 o pay) (okPart143410 o pay)) (Book.pair 143483 (okPart143447 o pay) (okPart143483 o pay)))) (Book.pair 143648 (Book.pair 143571 (Book.pair 143542 (okPart143510 o pay) (okPart143542 o pay)) (Book.pair 143616 (okPart143571 o pay) (okPart143616 o pay))) (Book.pair 143723 (Book.pair 143693 (okPart143648 o pay) (okPart143693 o pay)) (Book.pair 143786 (okPart143723 o pay) (okPart143786 o pay)))))

end MelissenBridge.Graphs.C9
