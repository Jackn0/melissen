import T.Tab9.C2.Page131786
import T.Tab9.C2.Page131829
import T.Tab9.C2.Page131881
import T.Tab9.C2.Page131948
import T.Tab9.C2.Page132010
import T.Tab9.C2.Page132067
import T.Tab9.C2.Page132119
import T.Tab9.C2.Page132164
import T.Tab9.C2.Page132215
import T.Tab9.C2.Page132276
import T.Tab9.C2.Page132342
import T.Tab9.C2.Page132408
import T.Tab9.C2.Page132469
import T.Tab9.C2.Page132522
import T.Tab9.C2.Page132565
import T.Tab9.C2.Page132614

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub131786 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub131786.done (Solved 9 T B) :=
  (Book.pair 132215 (Book.pair 132010 (Book.pair 131881 (Book.pair 131829 (okPart131786 o pay) (okPart131829 o pay)) (Book.pair 131948 (okPart131881 o pay) (okPart131948 o pay))) (Book.pair 132119 (Book.pair 132067 (okPart132010 o pay) (okPart132067 o pay)) (Book.pair 132164 (okPart132119 o pay) (okPart132164 o pay)))) (Book.pair 132469 (Book.pair 132342 (Book.pair 132276 (okPart132215 o pay) (okPart132276 o pay)) (Book.pair 132408 (okPart132342 o pay) (okPart132408 o pay))) (Book.pair 132565 (Book.pair 132522 (okPart132469 o pay) (okPart132522 o pay)) (Book.pair 132614 (okPart132565 o pay) (okPart132614 o pay)))))

end MelissenBridge.Graphs.C9
