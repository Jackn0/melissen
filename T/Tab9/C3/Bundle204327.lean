import T.Tab9.C3.Page204327
import T.Tab9.C3.Page204369
import T.Tab9.C3.Page204402
import T.Tab9.C3.Page204432
import T.Tab9.C3.Page204468
import T.Tab9.C3.Page204491
import T.Tab9.C3.Page204520
import T.Tab9.C3.Page204546
import T.Tab9.C3.Page204582
import T.Tab9.C3.Page204609
import T.Tab9.C3.Page204650
import T.Tab9.C3.Page204713
import T.Tab9.C3.Page204760
import T.Tab9.C3.Page204800
import T.Tab9.C3.Page204840
import T.Tab9.C3.Page204876

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub204327 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub204327.done (Solved 9 T B) :=
  (Book.pair 204582 (Book.pair 204468 (Book.pair 204402 (Book.pair 204369 (okPart204327 o pay) (okPart204369 o pay)) (Book.pair 204432 (okPart204402 o pay) (okPart204432 o pay))) (Book.pair 204520 (Book.pair 204491 (okPart204468 o pay) (okPart204491 o pay)) (Book.pair 204546 (okPart204520 o pay) (okPart204546 o pay)))) (Book.pair 204760 (Book.pair 204650 (Book.pair 204609 (okPart204582 o pay) (okPart204609 o pay)) (Book.pair 204713 (okPart204650 o pay) (okPart204713 o pay))) (Book.pair 204840 (Book.pair 204800 (okPart204760 o pay) (okPart204800 o pay)) (Book.pair 204876 (okPart204840 o pay) (okPart204876 o pay)))))

end MelissenBridge.Graphs.C9
