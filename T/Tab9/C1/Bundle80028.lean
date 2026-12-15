import T.Tab9.C1.Page80028
import T.Tab9.C1.Page80073
import T.Tab9.C1.Page80106
import T.Tab9.C1.Page80141
import T.Tab9.C1.Page80172
import T.Tab9.C1.Page80206
import T.Tab9.C1.Page80244
import T.Tab9.C1.Page80269
import T.Tab9.C1.Page80296
import T.Tab9.C1.Page80330
import T.Tab9.C1.Page80378
import T.Tab9.C1.Page80445
import T.Tab9.C1.Page80509
import T.Tab9.C1.Page80564
import T.Tab9.C1.Page80604
import T.Tab9.C1.Page80641

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub80028 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub80028.done (Solved 9 T B) :=
  (Book.pair 80296 (Book.pair 80172 (Book.pair 80106 (Book.pair 80073 (okPart80028 o pay) (okPart80073 o pay)) (Book.pair 80141 (okPart80106 o pay) (okPart80141 o pay))) (Book.pair 80244 (Book.pair 80206 (okPart80172 o pay) (okPart80206 o pay)) (Book.pair 80269 (okPart80244 o pay) (okPart80269 o pay)))) (Book.pair 80509 (Book.pair 80378 (Book.pair 80330 (okPart80296 o pay) (okPart80330 o pay)) (Book.pair 80445 (okPart80378 o pay) (okPart80445 o pay))) (Book.pair 80604 (Book.pair 80564 (okPart80509 o pay) (okPart80564 o pay)) (Book.pair 80641 (okPart80604 o pay) (okPart80641 o pay)))))

end MelissenBridge.Graphs.C9
