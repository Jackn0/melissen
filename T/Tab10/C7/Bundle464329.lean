import T.Tab10.C7.Page464329
import T.Tab10.C7.Page464379
import T.Tab10.C7.Page464444
import T.Tab10.C7.Page464502
import T.Tab10.C7.Page464534
import T.Tab10.C7.Page464583
import T.Tab10.C7.Page464621
import T.Tab10.C7.Page464668
import T.Tab10.C7.Page464725
import T.Tab10.C7.Page464791
import T.Tab10.C7.Page464837
import T.Tab10.C7.Page464897
import T.Tab10.C7.Page464956
import T.Tab10.C7.Page465006
import T.Tab10.C7.Page465079
import T.Tab10.C7.Page465130

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub464329 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub464329.done (Solved 10 T B) :=
  (Book.pair 464725 (Book.pair 464534 (Book.pair 464444 (Book.pair 464379 (okPart464329 o pay) (okPart464379 o pay)) (Book.pair 464502 (okPart464444 o pay) (okPart464502 o pay))) (Book.pair 464621 (Book.pair 464583 (okPart464534 o pay) (okPart464583 o pay)) (Book.pair 464668 (okPart464621 o pay) (okPart464668 o pay)))) (Book.pair 464956 (Book.pair 464837 (Book.pair 464791 (okPart464725 o pay) (okPart464791 o pay)) (Book.pair 464897 (okPart464837 o pay) (okPart464897 o pay))) (Book.pair 465079 (Book.pair 465006 (okPart464956 o pay) (okPart465006 o pay)) (Book.pair 465130 (okPart465079 o pay) (okPart465130 o pay)))))

end MelissenBridge.Graphs.C10
