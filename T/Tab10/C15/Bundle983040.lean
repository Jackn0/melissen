import T.Tab10.C15.Page983040
import T.Tab10.C15.Page983090
import T.Tab10.C15.Page983136
import T.Tab10.C15.Page983185
import T.Tab10.C15.Page983230
import T.Tab10.C15.Page983281
import T.Tab10.C15.Page983324
import T.Tab10.C15.Page983371
import T.Tab10.C15.Page983416
import T.Tab10.C15.Page983459
import T.Tab10.C15.Page983510
import T.Tab10.C15.Page983557
import T.Tab10.C15.Page983612
import T.Tab10.C15.Page983663
import T.Tab10.C15.Page983700
import T.Tab10.C15.Page983754

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub983040 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub983040.done (Solved 10 T B) :=
  (Book.pair 983416 (Book.pair 983230 (Book.pair 983136 (Book.pair 983090 (okPart983040 o pay) (okPart983090 o pay)) (Book.pair 983185 (okPart983136 o pay) (okPart983185 o pay))) (Book.pair 983324 (Book.pair 983281 (okPart983230 o pay) (okPart983281 o pay)) (Book.pair 983371 (okPart983324 o pay) (okPart983371 o pay)))) (Book.pair 983612 (Book.pair 983510 (Book.pair 983459 (okPart983416 o pay) (okPart983459 o pay)) (Book.pair 983557 (okPart983510 o pay) (okPart983557 o pay))) (Book.pair 983700 (Book.pair 983663 (okPart983612 o pay) (okPart983663 o pay)) (Book.pair 983754 (okPart983700 o pay) (okPart983754 o pay)))))

end MelissenBridge.Graphs.C10
