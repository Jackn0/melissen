import T.Tab9.C2.Page141702
import T.Tab9.C2.Page141738
import T.Tab9.C2.Page141792
import T.Tab9.C2.Page141835
import T.Tab9.C2.Page141875
import T.Tab9.C2.Page141914
import T.Tab9.C2.Page141955
import T.Tab9.C2.Page141999
import T.Tab9.C2.Page142074
import T.Tab9.C2.Page142142
import T.Tab9.C2.Page142197
import T.Tab9.C2.Page142251
import T.Tab9.C2.Page142320
import T.Tab9.C2.Page142389
import T.Tab9.C2.Page142436
import T.Tab9.C2.Page142482

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub141702 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub141702.done (Solved 9 T B) :=
  (Book.pair 142074 (Book.pair 141875 (Book.pair 141792 (Book.pair 141738 (okPart141702 o pay) (okPart141738 o pay)) (Book.pair 141835 (okPart141792 o pay) (okPart141835 o pay))) (Book.pair 141955 (Book.pair 141914 (okPart141875 o pay) (okPart141914 o pay)) (Book.pair 141999 (okPart141955 o pay) (okPart141999 o pay)))) (Book.pair 142320 (Book.pair 142197 (Book.pair 142142 (okPart142074 o pay) (okPart142142 o pay)) (Book.pair 142251 (okPart142197 o pay) (okPart142251 o pay))) (Book.pair 142436 (Book.pair 142389 (okPart142320 o pay) (okPart142389 o pay)) (Book.pair 142482 (okPart142436 o pay) (okPart142482 o pay)))))

end MelissenBridge.Graphs.C9
