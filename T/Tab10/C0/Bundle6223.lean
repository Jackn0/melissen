import T.Tab10.C0.Page6223
import T.Tab10.C0.Page6287
import T.Tab10.C0.Page6348
import T.Tab10.C0.Page6408
import T.Tab10.C0.Page6465
import T.Tab10.C0.Page6518
import T.Tab10.C0.Page6578
import T.Tab10.C0.Page6637
import T.Tab10.C0.Page6693
import T.Tab10.C0.Page6765
import T.Tab10.C0.Page6823
import T.Tab10.C0.Page6877
import T.Tab10.C0.Page6952
import T.Tab10.C0.Page7010
import T.Tab10.C0.Page7076
import T.Tab10.C0.Page7144

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub6223 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub6223.done (Solved 10 T B) :=
  (Book.pair 6693 (Book.pair 6465 (Book.pair 6348 (Book.pair 6287 (okPart6223 o pay) (okPart6287 o pay)) (Book.pair 6408 (okPart6348 o pay) (okPart6408 o pay))) (Book.pair 6578 (Book.pair 6518 (okPart6465 o pay) (okPart6518 o pay)) (Book.pair 6637 (okPart6578 o pay) (okPart6637 o pay)))) (Book.pair 6952 (Book.pair 6823 (Book.pair 6765 (okPart6693 o pay) (okPart6765 o pay)) (Book.pair 6877 (okPart6823 o pay) (okPart6877 o pay))) (Book.pair 7076 (Book.pair 7010 (okPart6952 o pay) (okPart7010 o pay)) (Book.pair 7144 (okPart7076 o pay) (okPart7144 o pay)))))

end MelissenBridge.Graphs.C10
