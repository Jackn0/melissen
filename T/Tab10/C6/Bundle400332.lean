import T.Tab10.C6.Page400332
import T.Tab10.C6.Page400378
import T.Tab10.C6.Page400441
import T.Tab10.C6.Page400492
import T.Tab10.C6.Page400536
import T.Tab10.C6.Page400581
import T.Tab10.C6.Page400632
import T.Tab10.C6.Page400668
import T.Tab10.C6.Page400720
import T.Tab10.C6.Page400782
import T.Tab10.C6.Page400838
import T.Tab10.C6.Page400890
import T.Tab10.C6.Page400940
import T.Tab10.C6.Page400999
import T.Tab10.C6.Page401069
import T.Tab10.C6.Page401127

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub400332 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub400332.done (Solved 10 T B) :=
  (Book.pair 400720 (Book.pair 400536 (Book.pair 400441 (Book.pair 400378 (okPart400332 o pay) (okPart400378 o pay)) (Book.pair 400492 (okPart400441 o pay) (okPart400492 o pay))) (Book.pair 400632 (Book.pair 400581 (okPart400536 o pay) (okPart400581 o pay)) (Book.pair 400668 (okPart400632 o pay) (okPart400668 o pay)))) (Book.pair 400940 (Book.pair 400838 (Book.pair 400782 (okPart400720 o pay) (okPart400782 o pay)) (Book.pair 400890 (okPart400838 o pay) (okPart400890 o pay))) (Book.pair 401069 (Book.pair 400999 (okPart400940 o pay) (okPart400999 o pay)) (Book.pair 401127 (okPart401069 o pay) (okPart401127 o pay)))))

end MelissenBridge.Graphs.C10
