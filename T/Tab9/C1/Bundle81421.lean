import T.Tab9.C1.Page81421
import T.Tab9.C1.Page81454
import T.Tab9.C1.Page81485
import T.Tab9.C1.Page81526
import T.Tab9.C1.Page81560
import T.Tab9.C1.Page81600
import T.Tab9.C1.Page81643
import T.Tab9.C1.Page81694
import T.Tab9.C1.Page81737
import T.Tab9.C1.Page81776
import T.Tab9.C1.Page81803
import T.Tab9.C1.Page81840
import T.Tab9.C1.Page81879
import T.Tab9.C1.Page81919
import T.Tab9.C1.Page81955
import T.Tab9.C1.Page81993

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub81421 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub81421.done (Solved 9 T B) :=
  (Book.pair 81737 (Book.pair 81560 (Book.pair 81485 (Book.pair 81454 (okPart81421 o pay) (okPart81454 o pay)) (Book.pair 81526 (okPart81485 o pay) (okPart81526 o pay))) (Book.pair 81643 (Book.pair 81600 (okPart81560 o pay) (okPart81600 o pay)) (Book.pair 81694 (okPart81643 o pay) (okPart81694 o pay)))) (Book.pair 81879 (Book.pair 81803 (Book.pair 81776 (okPart81737 o pay) (okPart81776 o pay)) (Book.pair 81840 (okPart81803 o pay) (okPart81840 o pay))) (Book.pair 81955 (Book.pair 81919 (okPart81879 o pay) (okPart81919 o pay)) (Book.pair 81993 (okPart81955 o pay) (okPart81993 o pay)))))

end MelissenBridge.Graphs.C9
