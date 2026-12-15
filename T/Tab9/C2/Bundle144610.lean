import T.Tab9.C2.Page144610
import T.Tab9.C2.Page144650
import T.Tab9.C2.Page144692
import T.Tab9.C2.Page144731
import T.Tab9.C2.Page144766
import T.Tab9.C2.Page144803
import T.Tab9.C2.Page144869
import T.Tab9.C2.Page144941
import T.Tab9.C2.Page145004
import T.Tab9.C2.Page145053
import T.Tab9.C2.Page145106
import T.Tab9.C2.Page145147
import T.Tab9.C2.Page145200
import T.Tab9.C2.Page145243
import T.Tab9.C2.Page145277
import T.Tab9.C2.Page145315

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub144610 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub144610.done (Solved 9 T B) :=
  (Book.pair 145004 (Book.pair 144766 (Book.pair 144692 (Book.pair 144650 (okPart144610 o pay) (okPart144650 o pay)) (Book.pair 144731 (okPart144692 o pay) (okPart144731 o pay))) (Book.pair 144869 (Book.pair 144803 (okPart144766 o pay) (okPart144803 o pay)) (Book.pair 144941 (okPart144869 o pay) (okPart144941 o pay)))) (Book.pair 145200 (Book.pair 145106 (Book.pair 145053 (okPart145004 o pay) (okPart145053 o pay)) (Book.pair 145147 (okPart145106 o pay) (okPart145147 o pay))) (Book.pair 145277 (Book.pair 145243 (okPart145200 o pay) (okPart145243 o pay)) (Book.pair 145315 (okPart145277 o pay) (okPart145315 o pay)))))

end MelissenBridge.Graphs.C9
