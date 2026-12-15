import T.Tab9.C2.Page133398
import T.Tab9.C2.Page133444
import T.Tab9.C2.Page133486
import T.Tab9.C2.Page133524
import T.Tab9.C2.Page133560
import T.Tab9.C2.Page133591
import T.Tab9.C2.Page133628
import T.Tab9.C2.Page133675
import T.Tab9.C2.Page133724
import T.Tab9.C2.Page133768
import T.Tab9.C2.Page133826
import T.Tab9.C2.Page133886
import T.Tab9.C2.Page133942
import T.Tab9.C2.Page134001
import T.Tab9.C2.Page134059
import T.Tab9.C2.Page134115

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub133398 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub133398.done (Solved 9 T B) :=
  (Book.pair 133724 (Book.pair 133560 (Book.pair 133486 (Book.pair 133444 (okPart133398 o pay) (okPart133444 o pay)) (Book.pair 133524 (okPart133486 o pay) (okPart133524 o pay))) (Book.pair 133628 (Book.pair 133591 (okPart133560 o pay) (okPart133591 o pay)) (Book.pair 133675 (okPart133628 o pay) (okPart133675 o pay)))) (Book.pair 133942 (Book.pair 133826 (Book.pair 133768 (okPart133724 o pay) (okPart133768 o pay)) (Book.pair 133886 (okPart133826 o pay) (okPart133886 o pay))) (Book.pair 134059 (Book.pair 134001 (okPart133942 o pay) (okPart134001 o pay)) (Book.pair 134115 (okPart134059 o pay) (okPart134115 o pay)))))

end MelissenBridge.Graphs.C9
