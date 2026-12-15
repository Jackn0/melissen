import T.Tab10.C11.Page722242
import T.Tab10.C11.Page722308
import T.Tab10.C11.Page722360
import T.Tab10.C11.Page722404
import T.Tab10.C11.Page722452
import T.Tab10.C11.Page722502
import T.Tab10.C11.Page722549
import T.Tab10.C11.Page722590
import T.Tab10.C11.Page722628
import T.Tab10.C11.Page722680
import T.Tab10.C11.Page722698
import T.Tab10.C11.Page722714
import T.Tab10.C11.Page722756
import T.Tab10.C11.Page722811
import T.Tab10.C11.Page722865
import T.Tab10.C11.Page722917

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub722242 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub722242.done (Solved 10 T B) :=
  (Book.pair 722628 (Book.pair 722452 (Book.pair 722360 (Book.pair 722308 (okPart722242 o pay) (okPart722308 o pay)) (Book.pair 722404 (okPart722360 o pay) (okPart722404 o pay))) (Book.pair 722549 (Book.pair 722502 (okPart722452 o pay) (okPart722502 o pay)) (Book.pair 722590 (okPart722549 o pay) (okPart722590 o pay)))) (Book.pair 722756 (Book.pair 722698 (Book.pair 722680 (okPart722628 o pay) (okPart722680 o pay)) (Book.pair 722714 (okPart722698 o pay) (okPart722714 o pay))) (Book.pair 722865 (Book.pair 722811 (okPart722756 o pay) (okPart722811 o pay)) (Book.pair 722917 (okPart722865 o pay) (okPart722917 o pay)))))

end MelissenBridge.Graphs.C10
