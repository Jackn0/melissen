import T.Tab10.C2.Page138315
import T.Tab10.C2.Page138363
import T.Tab10.C2.Page138410
import T.Tab10.C2.Page138463
import T.Tab10.C2.Page138510
import T.Tab10.C2.Page138590
import T.Tab10.C2.Page138660
import T.Tab10.C2.Page138730
import T.Tab10.C2.Page138805
import T.Tab10.C2.Page138876
import T.Tab10.C2.Page138960
import T.Tab10.C2.Page139029
import T.Tab10.C2.Page139100
import T.Tab10.C2.Page139170
import T.Tab10.C2.Page139237
import T.Tab10.C2.Page139293

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub138315 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub138315.done (Solved 10 T B) :=
  (Book.pair 138805 (Book.pair 138510 (Book.pair 138410 (Book.pair 138363 (okPart138315 o pay) (okPart138363 o pay)) (Book.pair 138463 (okPart138410 o pay) (okPart138463 o pay))) (Book.pair 138660 (Book.pair 138590 (okPart138510 o pay) (okPart138590 o pay)) (Book.pair 138730 (okPart138660 o pay) (okPart138730 o pay)))) (Book.pair 139100 (Book.pair 138960 (Book.pair 138876 (okPart138805 o pay) (okPart138876 o pay)) (Book.pair 139029 (okPart138960 o pay) (okPart139029 o pay))) (Book.pair 139237 (Book.pair 139170 (okPart139100 o pay) (okPart139170 o pay)) (Book.pair 139293 (okPart139237 o pay) (okPart139293 o pay)))))

end MelissenBridge.Graphs.C10
