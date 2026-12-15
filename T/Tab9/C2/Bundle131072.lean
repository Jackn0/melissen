import T.Tab9.C2.Page131072
import T.Tab9.C2.Page131108
import T.Tab9.C2.Page131150
import T.Tab9.C2.Page131192
import T.Tab9.C2.Page131239
import T.Tab9.C2.Page131285
import T.Tab9.C2.Page131322
import T.Tab9.C2.Page131360
import T.Tab9.C2.Page131402
import T.Tab9.C2.Page131450
import T.Tab9.C2.Page131497
import T.Tab9.C2.Page131540
import T.Tab9.C2.Page131595
import T.Tab9.C2.Page131647
import T.Tab9.C2.Page131698
import T.Tab9.C2.Page131745

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub131072 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub131072.done (Solved 9 T B) :=
  (Book.pair 131402 (Book.pair 131239 (Book.pair 131150 (Book.pair 131108 (okPart131072 o pay) (okPart131108 o pay)) (Book.pair 131192 (okPart131150 o pay) (okPart131192 o pay))) (Book.pair 131322 (Book.pair 131285 (okPart131239 o pay) (okPart131285 o pay)) (Book.pair 131360 (okPart131322 o pay) (okPart131360 o pay)))) (Book.pair 131595 (Book.pair 131497 (Book.pair 131450 (okPart131402 o pay) (okPart131450 o pay)) (Book.pair 131540 (okPart131497 o pay) (okPart131540 o pay))) (Book.pair 131698 (Book.pair 131647 (okPart131595 o pay) (okPart131647 o pay)) (Book.pair 131745 (okPart131698 o pay) (okPart131745 o pay)))))

end MelissenBridge.Graphs.C9
