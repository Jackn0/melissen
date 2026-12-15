import T.Tab10.C8.Page531189
import T.Tab10.C8.Page531240
import T.Tab10.C8.Page531282
import T.Tab10.C8.Page531326
import T.Tab10.C8.Page531379
import T.Tab10.C8.Page531431
import T.Tab10.C8.Page531474
import T.Tab10.C8.Page531521
import T.Tab10.C8.Page531566
import T.Tab10.C8.Page531603
import T.Tab10.C8.Page531643
import T.Tab10.C8.Page531699
import T.Tab10.C8.Page531754
import T.Tab10.C8.Page531810
import T.Tab10.C8.Page531875
import T.Tab10.C8.Page531950

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub531189 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub531189.done (Solved 10 T B) :=
  (Book.pair 531566 (Book.pair 531379 (Book.pair 531282 (Book.pair 531240 (okPart531189 o pay) (okPart531240 o pay)) (Book.pair 531326 (okPart531282 o pay) (okPart531326 o pay))) (Book.pair 531474 (Book.pair 531431 (okPart531379 o pay) (okPart531431 o pay)) (Book.pair 531521 (okPart531474 o pay) (okPart531521 o pay)))) (Book.pair 531754 (Book.pair 531643 (Book.pair 531603 (okPart531566 o pay) (okPart531603 o pay)) (Book.pair 531699 (okPart531643 o pay) (okPart531699 o pay))) (Book.pair 531875 (Book.pair 531810 (okPart531754 o pay) (okPart531810 o pay)) (Book.pair 531950 (okPart531875 o pay) (okPart531950 o pay)))))

end MelissenBridge.Graphs.C10
