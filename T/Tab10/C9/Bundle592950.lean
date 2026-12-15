import T.Tab10.C9.Page592950
import T.Tab10.C9.Page592991
import T.Tab10.C9.Page593025
import T.Tab10.C9.Page593063
import T.Tab10.C9.Page593105
import T.Tab10.C9.Page593149
import T.Tab10.C9.Page593197
import T.Tab10.C9.Page593265
import T.Tab10.C9.Page593320
import T.Tab10.C9.Page593369
import T.Tab10.C9.Page593415
import T.Tab10.C9.Page593459
import T.Tab10.C9.Page593496
import T.Tab10.C9.Page593549
import T.Tab10.C9.Page593597
import T.Tab10.C9.Page593629

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub592950 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub592950.done (Solved 10 T B) :=
  (Book.pair 593320 (Book.pair 593105 (Book.pair 593025 (Book.pair 592991 (okPart592950 o pay) (okPart592991 o pay)) (Book.pair 593063 (okPart593025 o pay) (okPart593063 o pay))) (Book.pair 593197 (Book.pair 593149 (okPart593105 o pay) (okPart593149 o pay)) (Book.pair 593265 (okPart593197 o pay) (okPart593265 o pay)))) (Book.pair 593496 (Book.pair 593415 (Book.pair 593369 (okPart593320 o pay) (okPart593369 o pay)) (Book.pair 593459 (okPart593415 o pay) (okPart593459 o pay))) (Book.pair 593597 (Book.pair 593549 (okPart593496 o pay) (okPart593549 o pay)) (Book.pair 593629 (okPart593597 o pay) (okPart593629 o pay)))))

end MelissenBridge.Graphs.C10
