import T.Tab9.C1.Page70168
import T.Tab9.C1.Page70224
import T.Tab9.C1.Page70283
import T.Tab9.C1.Page70333
import T.Tab9.C1.Page70380
import T.Tab9.C1.Page70430
import T.Tab9.C1.Page70482
import T.Tab9.C1.Page70540
import T.Tab9.C1.Page70601
import T.Tab9.C1.Page70674
import T.Tab9.C1.Page70740
import T.Tab9.C1.Page70809
import T.Tab9.C1.Page70860
import T.Tab9.C1.Page70916
import T.Tab9.C1.Page70966
import T.Tab9.C1.Page71024

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub70168 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub70168.done (Solved 9 T B) :=
  (Book.pair 70601 (Book.pair 70380 (Book.pair 70283 (Book.pair 70224 (okPart70168 o pay) (okPart70224 o pay)) (Book.pair 70333 (okPart70283 o pay) (okPart70333 o pay))) (Book.pair 70482 (Book.pair 70430 (okPart70380 o pay) (okPart70430 o pay)) (Book.pair 70540 (okPart70482 o pay) (okPart70540 o pay)))) (Book.pair 70860 (Book.pair 70740 (Book.pair 70674 (okPart70601 o pay) (okPart70674 o pay)) (Book.pair 70809 (okPart70740 o pay) (okPart70809 o pay))) (Book.pair 70966 (Book.pair 70916 (okPart70860 o pay) (okPart70916 o pay)) (Book.pair 71024 (okPart70966 o pay) (okPart71024 o pay)))))

end MelissenBridge.Graphs.C9
