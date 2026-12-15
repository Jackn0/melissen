import T.Tab10.C2.Page140160
import T.Tab10.C2.Page140201
import T.Tab10.C2.Page140247
import T.Tab10.C2.Page140291
import T.Tab10.C2.Page140335
import T.Tab10.C2.Page140399
import T.Tab10.C2.Page140465
import T.Tab10.C2.Page140517
import T.Tab10.C2.Page140562

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub140160 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub140160.done (Solved 10 T B) :=
  (Book.pair 140335 (Book.pair 140247 (Book.pair 140201 (okPart140160 o pay) (okPart140201 o pay)) (Book.pair 140291 (okPart140247 o pay) (okPart140291 o pay))) (Book.pair 140465 (Book.pair 140399 (okPart140335 o pay) (okPart140399 o pay)) (Book.pair 140517 (okPart140465 o pay) (Book.pair 140562 (okPart140517 o pay) (okPart140562 o pay)))))

end MelissenBridge.Graphs.C10
