import T.Tab9.C10.Page655360
import T.Tab9.C10.Page655375
import T.Tab9.C10.Page655423
import T.Tab9.C10.Page655473
import T.Tab9.C10.Page655527
import T.Tab9.C10.Page655574
import T.Tab9.C10.Page655629
import T.Tab9.C10.Page655679
import T.Tab9.C10.Page655727
import T.Tab9.C10.Page655774
import T.Tab9.C10.Page655825
import T.Tab9.C10.Page655871
import T.Tab9.C10.Page655910
import T.Tab9.C10.Page655943
import T.Tab9.C10.Page655992
import T.Tab9.C10.Page656036

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub655360 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub655360.done (Solved 9 T B) :=
  (Book.pair 655727 (Book.pair 655527 (Book.pair 655423 (Book.pair 655375 (okPart655360 o pay) (okPart655375 o pay)) (Book.pair 655473 (okPart655423 o pay) (okPart655473 o pay))) (Book.pair 655629 (Book.pair 655574 (okPart655527 o pay) (okPart655574 o pay)) (Book.pair 655679 (okPart655629 o pay) (okPart655679 o pay)))) (Book.pair 655910 (Book.pair 655825 (Book.pair 655774 (okPart655727 o pay) (okPart655774 o pay)) (Book.pair 655871 (okPart655825 o pay) (okPart655871 o pay))) (Book.pair 655992 (Book.pair 655943 (okPart655910 o pay) (okPart655943 o pay)) (Book.pair 656036 (okPart655992 o pay) (okPart656036 o pay)))))

end MelissenBridge.Graphs.C9
