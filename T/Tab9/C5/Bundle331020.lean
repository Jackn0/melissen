import T.Tab9.C5.Page331020
import T.Tab9.C5.Page331066
import T.Tab9.C5.Page331096
import T.Tab9.C5.Page331124
import T.Tab9.C5.Page331152
import T.Tab9.C5.Page331182
import T.Tab9.C5.Page331212
import T.Tab9.C5.Page331239
import T.Tab9.C5.Page331256
import T.Tab9.C5.Page331272
import T.Tab9.C5.Page331288
import T.Tab9.C5.Page331329
import T.Tab9.C5.Page331375
import T.Tab9.C5.Page331429
import T.Tab9.C5.Page331469
import T.Tab9.C5.Page331516

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub331020 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub331020.done (Solved 9 T B) :=
  (Book.pair 331256 (Book.pair 331152 (Book.pair 331096 (Book.pair 331066 (okPart331020 o pay) (okPart331066 o pay)) (Book.pair 331124 (okPart331096 o pay) (okPart331124 o pay))) (Book.pair 331212 (Book.pair 331182 (okPart331152 o pay) (okPart331182 o pay)) (Book.pair 331239 (okPart331212 o pay) (okPart331239 o pay)))) (Book.pair 331375 (Book.pair 331288 (Book.pair 331272 (okPart331256 o pay) (okPart331272 o pay)) (Book.pair 331329 (okPart331288 o pay) (okPart331329 o pay))) (Book.pair 331469 (Book.pair 331429 (okPart331375 o pay) (okPart331429 o pay)) (Book.pair 331516 (okPart331469 o pay) (okPart331516 o pay)))))

end MelissenBridge.Graphs.C9
