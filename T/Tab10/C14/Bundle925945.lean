import T.Tab10.C14.Page925945
import T.Tab10.C14.Page925991
import T.Tab10.C14.Page926035
import T.Tab10.C14.Page926076
import T.Tab10.C14.Page926113
import T.Tab10.C14.Page926164
import T.Tab10.C14.Page926198
import T.Tab10.C14.Page926249
import T.Tab10.C14.Page926286
import T.Tab10.C14.Page926324
import T.Tab10.C14.Page926361
import T.Tab10.C14.Page926414
import T.Tab10.C14.Page926472
import T.Tab10.C14.Page926520
import T.Tab10.C14.Page926564
import T.Tab10.C14.Page926608

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub925945 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub925945.done (Solved 10 T B) :=
  (Book.pair 926286 (Book.pair 926113 (Book.pair 926035 (Book.pair 925991 (okPart925945 o pay) (okPart925991 o pay)) (Book.pair 926076 (okPart926035 o pay) (okPart926076 o pay))) (Book.pair 926198 (Book.pair 926164 (okPart926113 o pay) (okPart926164 o pay)) (Book.pair 926249 (okPart926198 o pay) (okPart926249 o pay)))) (Book.pair 926472 (Book.pair 926361 (Book.pair 926324 (okPart926286 o pay) (okPart926324 o pay)) (Book.pair 926414 (okPart926361 o pay) (okPart926414 o pay))) (Book.pair 926564 (Book.pair 926520 (okPart926472 o pay) (okPart926520 o pay)) (Book.pair 926608 (okPart926564 o pay) (okPart926608 o pay)))))

end MelissenBridge.Graphs.C10
