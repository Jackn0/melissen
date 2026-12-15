import T.Tab9.C2.Page145353
import T.Tab9.C2.Page145393
import T.Tab9.C2.Page145442
import T.Tab9.C2.Page145488
import T.Tab9.C2.Page145536
import T.Tab9.C2.Page145585
import T.Tab9.C2.Page145628
import T.Tab9.C2.Page145680
import T.Tab9.C2.Page145724
import T.Tab9.C2.Page145765
import T.Tab9.C2.Page145807
import T.Tab9.C2.Page145848
import T.Tab9.C2.Page145890
import T.Tab9.C2.Page145929
import T.Tab9.C2.Page145982
import T.Tab9.C2.Page146042

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub145353 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub145353.done (Solved 9 T B) :=
  (Book.pair 145724 (Book.pair 145536 (Book.pair 145442 (Book.pair 145393 (okPart145353 o pay) (okPart145393 o pay)) (Book.pair 145488 (okPart145442 o pay) (okPart145488 o pay))) (Book.pair 145628 (Book.pair 145585 (okPart145536 o pay) (okPart145585 o pay)) (Book.pair 145680 (okPart145628 o pay) (okPart145680 o pay)))) (Book.pair 145890 (Book.pair 145807 (Book.pair 145765 (okPart145724 o pay) (okPart145765 o pay)) (Book.pair 145848 (okPart145807 o pay) (okPart145848 o pay))) (Book.pair 145982 (Book.pair 145929 (okPart145890 o pay) (okPart145929 o pay)) (Book.pair 146042 (okPart145982 o pay) (okPart146042 o pay)))))

end MelissenBridge.Graphs.C9
