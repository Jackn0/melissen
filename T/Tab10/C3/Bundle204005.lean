import T.Tab10.C3.Page204005
import T.Tab10.C3.Page204070
import T.Tab10.C3.Page204123
import T.Tab10.C3.Page204177
import T.Tab10.C3.Page204222
import T.Tab10.C3.Page204276
import T.Tab10.C3.Page204321
import T.Tab10.C3.Page204362
import T.Tab10.C3.Page204433
import T.Tab10.C3.Page204497
import T.Tab10.C3.Page204559

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub204005 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub204005.done (Solved 10 T B) :=
  (Book.pair 204276 (Book.pair 204123 (Book.pair 204070 (okPart204005 o pay) (okPart204070 o pay)) (Book.pair 204177 (okPart204123 o pay) (Book.pair 204222 (okPart204177 o pay) (okPart204222 o pay)))) (Book.pair 204433 (Book.pair 204321 (okPart204276 o pay) (Book.pair 204362 (okPart204321 o pay) (okPart204362 o pay))) (Book.pair 204497 (okPart204433 o pay) (Book.pair 204559 (okPart204497 o pay) (okPart204559 o pay)))))

end MelissenBridge.Graphs.C10
