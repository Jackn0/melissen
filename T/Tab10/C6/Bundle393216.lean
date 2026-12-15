import T.Tab10.C6.Page393216
import T.Tab10.C6.Page393279
import T.Tab10.C6.Page393340
import T.Tab10.C6.Page393399
import T.Tab10.C6.Page393463
import T.Tab10.C6.Page393523
import T.Tab10.C6.Page393590
import T.Tab10.C6.Page393650
import T.Tab10.C6.Page393705
import T.Tab10.C6.Page393759
import T.Tab10.C6.Page393809
import T.Tab10.C6.Page393865
import T.Tab10.C6.Page393943
import T.Tab10.C6.Page394012
import T.Tab10.C6.Page394090
import T.Tab10.C6.Page394165

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub393216 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub393216.done (Solved 10 T B) :=
  (Book.pair 393705 (Book.pair 393463 (Book.pair 393340 (Book.pair 393279 (okPart393216 o pay) (okPart393279 o pay)) (Book.pair 393399 (okPart393340 o pay) (okPart393399 o pay))) (Book.pair 393590 (Book.pair 393523 (okPart393463 o pay) (okPart393523 o pay)) (Book.pair 393650 (okPart393590 o pay) (okPart393650 o pay)))) (Book.pair 393943 (Book.pair 393809 (Book.pair 393759 (okPart393705 o pay) (okPart393759 o pay)) (Book.pair 393865 (okPart393809 o pay) (okPart393865 o pay))) (Book.pair 394090 (Book.pair 394012 (okPart393943 o pay) (okPart394012 o pay)) (Book.pair 394165 (okPart394090 o pay) (okPart394165 o pay)))))

end MelissenBridge.Graphs.C10
