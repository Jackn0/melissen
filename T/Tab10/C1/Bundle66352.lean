import T.Tab10.C1.Page66352
import T.Tab10.C1.Page66406
import T.Tab10.C1.Page66461
import T.Tab10.C1.Page66518
import T.Tab10.C1.Page66567
import T.Tab10.C1.Page66619
import T.Tab10.C1.Page66680
import T.Tab10.C1.Page66746
import T.Tab10.C1.Page66809
import T.Tab10.C1.Page66889
import T.Tab10.C1.Page66966
import T.Tab10.C1.Page67027
import T.Tab10.C1.Page67095
import T.Tab10.C1.Page67163
import T.Tab10.C1.Page67224
import T.Tab10.C1.Page67284

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub66352 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub66352.done (Solved 10 T B) :=
  (Book.pair 66809 (Book.pair 66567 (Book.pair 66461 (Book.pair 66406 (okPart66352 o pay) (okPart66406 o pay)) (Book.pair 66518 (okPart66461 o pay) (okPart66518 o pay))) (Book.pair 66680 (Book.pair 66619 (okPart66567 o pay) (okPart66619 o pay)) (Book.pair 66746 (okPart66680 o pay) (okPart66746 o pay)))) (Book.pair 67095 (Book.pair 66966 (Book.pair 66889 (okPart66809 o pay) (okPart66889 o pay)) (Book.pair 67027 (okPart66966 o pay) (okPart67027 o pay))) (Book.pair 67224 (Book.pair 67163 (okPart67095 o pay) (okPart67163 o pay)) (Book.pair 67284 (okPart67224 o pay) (okPart67284 o pay)))))

end MelissenBridge.Graphs.C10
