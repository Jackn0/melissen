import T.Tab9.C2.Page135059
import T.Tab9.C2.Page135107
import T.Tab9.C2.Page135163
import T.Tab9.C2.Page135222
import T.Tab9.C2.Page135294
import T.Tab9.C2.Page135356
import T.Tab9.C2.Page135411
import T.Tab9.C2.Page135480
import T.Tab9.C2.Page135534
import T.Tab9.C2.Page135584
import T.Tab9.C2.Page135650
import T.Tab9.C2.Page135701
import T.Tab9.C2.Page135743
import T.Tab9.C2.Page135803
import T.Tab9.C2.Page135856
import T.Tab9.C2.Page135906

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub135059 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub135059.done (Solved 9 T B) :=
  (Book.pair 135534 (Book.pair 135294 (Book.pair 135163 (Book.pair 135107 (okPart135059 o pay) (okPart135107 o pay)) (Book.pair 135222 (okPart135163 o pay) (okPart135222 o pay))) (Book.pair 135411 (Book.pair 135356 (okPart135294 o pay) (okPart135356 o pay)) (Book.pair 135480 (okPart135411 o pay) (okPart135480 o pay)))) (Book.pair 135743 (Book.pair 135650 (Book.pair 135584 (okPart135534 o pay) (okPart135584 o pay)) (Book.pair 135701 (okPart135650 o pay) (okPart135701 o pay))) (Book.pair 135856 (Book.pair 135803 (okPart135743 o pay) (okPart135803 o pay)) (Book.pair 135906 (okPart135856 o pay) (okPart135906 o pay)))))

end MelissenBridge.Graphs.C9
