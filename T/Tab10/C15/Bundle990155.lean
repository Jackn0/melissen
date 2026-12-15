import T.Tab10.C15.Page990155
import T.Tab10.C15.Page990209
import T.Tab10.C15.Page990266
import T.Tab10.C15.Page990317
import T.Tab10.C15.Page990363
import T.Tab10.C15.Page990420
import T.Tab10.C15.Page990477
import T.Tab10.C15.Page990516
import T.Tab10.C15.Page990561
import T.Tab10.C15.Page990589
import T.Tab10.C15.Page990632
import T.Tab10.C15.Page990675
import T.Tab10.C15.Page990712
import T.Tab10.C15.Page990764
import T.Tab10.C15.Page990803
import T.Tab10.C15.Page990865

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub990155 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub990155.done (Solved 10 T B) :=
  (Book.pair 990561 (Book.pair 990363 (Book.pair 990266 (Book.pair 990209 (okPart990155 o pay) (okPart990209 o pay)) (Book.pair 990317 (okPart990266 o pay) (okPart990317 o pay))) (Book.pair 990477 (Book.pair 990420 (okPart990363 o pay) (okPart990420 o pay)) (Book.pair 990516 (okPart990477 o pay) (okPart990516 o pay)))) (Book.pair 990712 (Book.pair 990632 (Book.pair 990589 (okPart990561 o pay) (okPart990589 o pay)) (Book.pair 990675 (okPart990632 o pay) (okPart990675 o pay))) (Book.pair 990803 (Book.pair 990764 (okPart990712 o pay) (okPart990764 o pay)) (Book.pair 990865 (okPart990803 o pay) (okPart990865 o pay)))))

end MelissenBridge.Graphs.C10
