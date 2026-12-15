import T.Tab9.C3.Page200240
import T.Tab9.C3.Page200274
import T.Tab9.C3.Page200314
import T.Tab9.C3.Page200349
import T.Tab9.C3.Page200393
import T.Tab9.C3.Page200435
import T.Tab9.C3.Page200478
import T.Tab9.C3.Page200521
import T.Tab9.C3.Page200578
import T.Tab9.C3.Page200640
import T.Tab9.C3.Page200685
import T.Tab9.C3.Page200725
import T.Tab9.C3.Page200764
import T.Tab9.C3.Page200803
import T.Tab9.C3.Page200842
import T.Tab9.C3.Page200893

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub200240 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub200240.done (Solved 9 T B) :=
  (Book.pair 200578 (Book.pair 200393 (Book.pair 200314 (Book.pair 200274 (okPart200240 o pay) (okPart200274 o pay)) (Book.pair 200349 (okPart200314 o pay) (okPart200349 o pay))) (Book.pair 200478 (Book.pair 200435 (okPart200393 o pay) (okPart200435 o pay)) (Book.pair 200521 (okPart200478 o pay) (okPart200521 o pay)))) (Book.pair 200764 (Book.pair 200685 (Book.pair 200640 (okPart200578 o pay) (okPart200640 o pay)) (Book.pair 200725 (okPart200685 o pay) (okPart200725 o pay))) (Book.pair 200842 (Book.pair 200803 (okPart200764 o pay) (okPart200803 o pay)) (Book.pair 200893 (okPart200842 o pay) (okPart200893 o pay)))))

end MelissenBridge.Graphs.C9
