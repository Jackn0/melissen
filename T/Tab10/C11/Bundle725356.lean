import T.Tab10.C11.Page725356
import T.Tab10.C11.Page725402
import T.Tab10.C11.Page725446
import T.Tab10.C11.Page725494
import T.Tab10.C11.Page725545
import T.Tab10.C11.Page725586
import T.Tab10.C11.Page725628
import T.Tab10.C11.Page725679
import T.Tab10.C11.Page725735
import T.Tab10.C11.Page725775
import T.Tab10.C11.Page725835
import T.Tab10.C11.Page725897
import T.Tab10.C11.Page725959
import T.Tab10.C11.Page726010
import T.Tab10.C11.Page726045
import T.Tab10.C11.Page726078

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub725356 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub725356.done (Solved 10 T B) :=
  (Book.pair 725735 (Book.pair 725545 (Book.pair 725446 (Book.pair 725402 (okPart725356 o pay) (okPart725402 o pay)) (Book.pair 725494 (okPart725446 o pay) (okPart725494 o pay))) (Book.pair 725628 (Book.pair 725586 (okPart725545 o pay) (okPart725586 o pay)) (Book.pair 725679 (okPart725628 o pay) (okPart725679 o pay)))) (Book.pair 725959 (Book.pair 725835 (Book.pair 725775 (okPart725735 o pay) (okPart725775 o pay)) (Book.pair 725897 (okPart725835 o pay) (okPart725897 o pay))) (Book.pair 726045 (Book.pair 726010 (okPart725959 o pay) (okPart726010 o pay)) (Book.pair 726078 (okPart726045 o pay) (okPart726078 o pay)))))

end MelissenBridge.Graphs.C10
