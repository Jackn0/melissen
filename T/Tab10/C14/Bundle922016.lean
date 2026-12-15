import T.Tab10.C14.Page922016
import T.Tab10.C14.Page922061
import T.Tab10.C14.Page922105
import T.Tab10.C14.Page922174
import T.Tab10.C14.Page922239
import T.Tab10.C14.Page922288
import T.Tab10.C14.Page922341
import T.Tab10.C14.Page922391
import T.Tab10.C14.Page922458
import T.Tab10.C14.Page922505
import T.Tab10.C14.Page922552
import T.Tab10.C14.Page922609
import T.Tab10.C14.Page922661
import T.Tab10.C14.Page922720
import T.Tab10.C14.Page922765
import T.Tab10.C14.Page922794

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub922016 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub922016.done (Solved 10 T B) :=
  (Book.pair 922458 (Book.pair 922239 (Book.pair 922105 (Book.pair 922061 (okPart922016 o pay) (okPart922061 o pay)) (Book.pair 922174 (okPart922105 o pay) (okPart922174 o pay))) (Book.pair 922341 (Book.pair 922288 (okPart922239 o pay) (okPart922288 o pay)) (Book.pair 922391 (okPart922341 o pay) (okPart922391 o pay)))) (Book.pair 922661 (Book.pair 922552 (Book.pair 922505 (okPart922458 o pay) (okPart922505 o pay)) (Book.pair 922609 (okPart922552 o pay) (okPart922609 o pay))) (Book.pair 922765 (Book.pair 922720 (okPart922661 o pay) (okPart922720 o pay)) (Book.pair 922794 (okPart922765 o pay) (okPart922794 o pay)))))

end MelissenBridge.Graphs.C10
