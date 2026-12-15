import T.Tab9.C2.Page132665
import T.Tab9.C2.Page132713
import T.Tab9.C2.Page132758
import T.Tab9.C2.Page132800
import T.Tab9.C2.Page132861
import T.Tab9.C2.Page132908
import T.Tab9.C2.Page132947
import T.Tab9.C2.Page132997
import T.Tab9.C2.Page133041
import T.Tab9.C2.Page133078
import T.Tab9.C2.Page133116
import T.Tab9.C2.Page133157
import T.Tab9.C2.Page133201
import T.Tab9.C2.Page133238
import T.Tab9.C2.Page133294
import T.Tab9.C2.Page133351

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub132665 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub132665.done (Solved 9 T B) :=
  (Book.pair 133041 (Book.pair 132861 (Book.pair 132758 (Book.pair 132713 (okPart132665 o pay) (okPart132713 o pay)) (Book.pair 132800 (okPart132758 o pay) (okPart132800 o pay))) (Book.pair 132947 (Book.pair 132908 (okPart132861 o pay) (okPart132908 o pay)) (Book.pair 132997 (okPart132947 o pay) (okPart132997 o pay)))) (Book.pair 133201 (Book.pair 133116 (Book.pair 133078 (okPart133041 o pay) (okPart133078 o pay)) (Book.pair 133157 (okPart133116 o pay) (okPart133157 o pay))) (Book.pair 133294 (Book.pair 133238 (okPart133201 o pay) (okPart133238 o pay)) (Book.pair 133351 (okPart133294 o pay) (okPart133351 o pay)))))

end MelissenBridge.Graphs.C9
