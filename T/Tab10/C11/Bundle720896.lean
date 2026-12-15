import T.Tab10.C11.Page720896
import T.Tab10.C11.Page720957
import T.Tab10.C11.Page721007
import T.Tab10.C11.Page721053
import T.Tab10.C11.Page721104
import T.Tab10.C11.Page721169
import T.Tab10.C11.Page721227
import T.Tab10.C11.Page721281
import T.Tab10.C11.Page721328
import T.Tab10.C11.Page721371
import T.Tab10.C11.Page721404
import T.Tab10.C11.Page721438
import T.Tab10.C11.Page721480
import T.Tab10.C11.Page721515
import T.Tab10.C11.Page721538
import T.Tab10.C11.Page721558

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub720896 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub720896.done (Solved 10 T B) :=
  (Book.pair 721328 (Book.pair 721104 (Book.pair 721007 (Book.pair 720957 (okPart720896 o pay) (okPart720957 o pay)) (Book.pair 721053 (okPart721007 o pay) (okPart721053 o pay))) (Book.pair 721227 (Book.pair 721169 (okPart721104 o pay) (okPart721169 o pay)) (Book.pair 721281 (okPart721227 o pay) (okPart721281 o pay)))) (Book.pair 721480 (Book.pair 721404 (Book.pair 721371 (okPart721328 o pay) (okPart721371 o pay)) (Book.pair 721438 (okPart721404 o pay) (okPart721438 o pay))) (Book.pair 721538 (Book.pair 721515 (okPart721480 o pay) (okPart721515 o pay)) (Book.pair 721558 (okPart721538 o pay) (okPart721558 o pay)))))

end MelissenBridge.Graphs.C10
