import T.Tab9.C6.Page401241
import T.Tab9.C6.Page401287
import T.Tab9.C6.Page401335
import T.Tab9.C6.Page401375
import T.Tab9.C6.Page401420
import T.Tab9.C6.Page401454
import T.Tab9.C6.Page401490
import T.Tab9.C6.Page401532
import T.Tab9.C6.Page401578
import T.Tab9.C6.Page401622
import T.Tab9.C6.Page401656
import T.Tab9.C6.Page401682
import T.Tab9.C6.Page401718
import T.Tab9.C6.Page401749
import T.Tab9.C6.Page401787
import T.Tab9.C6.Page401831

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub401241 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub401241.done (Solved 9 T B) :=
  (Book.pair 401578 (Book.pair 401420 (Book.pair 401335 (Book.pair 401287 (okPart401241 o pay) (okPart401287 o pay)) (Book.pair 401375 (okPart401335 o pay) (okPart401375 o pay))) (Book.pair 401490 (Book.pair 401454 (okPart401420 o pay) (okPart401454 o pay)) (Book.pair 401532 (okPart401490 o pay) (okPart401532 o pay)))) (Book.pair 401718 (Book.pair 401656 (Book.pair 401622 (okPart401578 o pay) (okPart401622 o pay)) (Book.pair 401682 (okPart401656 o pay) (okPart401682 o pay))) (Book.pair 401787 (Book.pair 401749 (okPart401718 o pay) (okPart401749 o pay)) (Book.pair 401831 (okPart401787 o pay) (okPart401831 o pay)))))

end MelissenBridge.Graphs.C9
