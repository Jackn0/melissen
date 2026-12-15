import T.Tab9.C3.Page202985
import T.Tab9.C3.Page203023
import T.Tab9.C3.Page203065
import T.Tab9.C3.Page203111
import T.Tab9.C3.Page203156
import T.Tab9.C3.Page203201
import T.Tab9.C3.Page203244
import T.Tab9.C3.Page203283
import T.Tab9.C3.Page203349
import T.Tab9.C3.Page203404
import T.Tab9.C3.Page203444
import T.Tab9.C3.Page203485
import T.Tab9.C3.Page203519
import T.Tab9.C3.Page203557
import T.Tab9.C3.Page203602
import T.Tab9.C3.Page203651

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub202985 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub202985.done (Solved 9 T B) :=
  (Book.pair 203349 (Book.pair 203156 (Book.pair 203065 (Book.pair 203023 (okPart202985 o pay) (okPart203023 o pay)) (Book.pair 203111 (okPart203065 o pay) (okPart203111 o pay))) (Book.pair 203244 (Book.pair 203201 (okPart203156 o pay) (okPart203201 o pay)) (Book.pair 203283 (okPart203244 o pay) (okPart203283 o pay)))) (Book.pair 203519 (Book.pair 203444 (Book.pair 203404 (okPart203349 o pay) (okPart203404 o pay)) (Book.pair 203485 (okPart203444 o pay) (okPart203485 o pay))) (Book.pair 203602 (Book.pair 203557 (okPart203519 o pay) (okPart203557 o pay)) (Book.pair 203651 (okPart203602 o pay) (okPart203651 o pay)))))

end MelissenBridge.Graphs.C9
