import T.Tab9.C4.Page268801
import T.Tab9.C4.Page268844
import T.Tab9.C4.Page268893
import T.Tab9.C4.Page268962
import T.Tab9.C4.Page269023
import T.Tab9.C4.Page269073
import T.Tab9.C4.Page269125
import T.Tab9.C4.Page269189
import T.Tab9.C4.Page269237
import T.Tab9.C4.Page269288
import T.Tab9.C4.Page269339
import T.Tab9.C4.Page269393
import T.Tab9.C4.Page269435
import T.Tab9.C4.Page269481
import T.Tab9.C4.Page269518
import T.Tab9.C4.Page269566

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub268801 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub268801.done (Solved 9 T B) :=
  (Book.pair 269237 (Book.pair 269023 (Book.pair 268893 (Book.pair 268844 (okPart268801 o pay) (okPart268844 o pay)) (Book.pair 268962 (okPart268893 o pay) (okPart268962 o pay))) (Book.pair 269125 (Book.pair 269073 (okPart269023 o pay) (okPart269073 o pay)) (Book.pair 269189 (okPart269125 o pay) (okPart269189 o pay)))) (Book.pair 269435 (Book.pair 269339 (Book.pair 269288 (okPart269237 o pay) (okPart269288 o pay)) (Book.pair 269393 (okPart269339 o pay) (okPart269393 o pay))) (Book.pair 269518 (Book.pair 269481 (okPart269435 o pay) (okPart269481 o pay)) (Book.pair 269566 (okPart269518 o pay) (okPart269566 o pay)))))

end MelissenBridge.Graphs.C9
