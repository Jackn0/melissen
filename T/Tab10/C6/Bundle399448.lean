import T.Tab10.C6.Page399448
import T.Tab10.C6.Page399518
import T.Tab10.C6.Page399572
import T.Tab10.C6.Page399642
import T.Tab10.C6.Page399702
import T.Tab10.C6.Page399752
import T.Tab10.C6.Page399806
import T.Tab10.C6.Page399863
import T.Tab10.C6.Page399917
import T.Tab10.C6.Page399983
import T.Tab10.C6.Page400034
import T.Tab10.C6.Page400088
import T.Tab10.C6.Page400137
import T.Tab10.C6.Page400176
import T.Tab10.C6.Page400208
import T.Tab10.C6.Page400270

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub399448 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub399448.done (Solved 10 T B) :=
  (Book.pair 399917 (Book.pair 399702 (Book.pair 399572 (Book.pair 399518 (okPart399448 o pay) (okPart399518 o pay)) (Book.pair 399642 (okPart399572 o pay) (okPart399642 o pay))) (Book.pair 399806 (Book.pair 399752 (okPart399702 o pay) (okPart399752 o pay)) (Book.pair 399863 (okPart399806 o pay) (okPart399863 o pay)))) (Book.pair 400137 (Book.pair 400034 (Book.pair 399983 (okPart399917 o pay) (okPart399983 o pay)) (Book.pair 400088 (okPart400034 o pay) (okPart400088 o pay))) (Book.pair 400208 (Book.pair 400176 (okPart400137 o pay) (okPart400176 o pay)) (Book.pair 400270 (okPart400208 o pay) (okPart400270 o pay)))))

end MelissenBridge.Graphs.C10
