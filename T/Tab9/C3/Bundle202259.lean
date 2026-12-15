import T.Tab9.C3.Page202259
import T.Tab9.C3.Page202286
import T.Tab9.C3.Page202319
import T.Tab9.C3.Page202374
import T.Tab9.C3.Page202436
import T.Tab9.C3.Page202499
import T.Tab9.C3.Page202566
import T.Tab9.C3.Page202610
import T.Tab9.C3.Page202653
import T.Tab9.C3.Page202695
import T.Tab9.C3.Page202740
import T.Tab9.C3.Page202791
import T.Tab9.C3.Page202825
import T.Tab9.C3.Page202872
import T.Tab9.C3.Page202919
import T.Tab9.C3.Page202952

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub202259 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub202259.done (Solved 9 T B) :=
  (Book.pair 202653 (Book.pair 202436 (Book.pair 202319 (Book.pair 202286 (okPart202259 o pay) (okPart202286 o pay)) (Book.pair 202374 (okPart202319 o pay) (okPart202374 o pay))) (Book.pair 202566 (Book.pair 202499 (okPart202436 o pay) (okPart202499 o pay)) (Book.pair 202610 (okPart202566 o pay) (okPart202610 o pay)))) (Book.pair 202825 (Book.pair 202740 (Book.pair 202695 (okPart202653 o pay) (okPart202695 o pay)) (Book.pair 202791 (okPart202740 o pay) (okPart202791 o pay))) (Book.pair 202919 (Book.pair 202872 (okPart202825 o pay) (okPart202872 o pay)) (Book.pair 202952 (okPart202919 o pay) (okPart202952 o pay)))))

end MelissenBridge.Graphs.C9
