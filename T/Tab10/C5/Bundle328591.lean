import T.Tab10.C5.Page328591
import T.Tab10.C5.Page328642
import T.Tab10.C5.Page328702
import T.Tab10.C5.Page328742
import T.Tab10.C5.Page328791
import T.Tab10.C5.Page328840
import T.Tab10.C5.Page328888
import T.Tab10.C5.Page328944
import T.Tab10.C5.Page329005
import T.Tab10.C5.Page329071
import T.Tab10.C5.Page329132
import T.Tab10.C5.Page329196
import T.Tab10.C5.Page329263
import T.Tab10.C5.Page329326
import T.Tab10.C5.Page329391
import T.Tab10.C5.Page329461

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub328591 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub328591.done (Solved 10 T B) :=
  (Book.pair 329005 (Book.pair 328791 (Book.pair 328702 (Book.pair 328642 (okPart328591 o pay) (okPart328642 o pay)) (Book.pair 328742 (okPart328702 o pay) (okPart328742 o pay))) (Book.pair 328888 (Book.pair 328840 (okPart328791 o pay) (okPart328840 o pay)) (Book.pair 328944 (okPart328888 o pay) (okPart328944 o pay)))) (Book.pair 329263 (Book.pair 329132 (Book.pair 329071 (okPart329005 o pay) (okPart329071 o pay)) (Book.pair 329196 (okPart329132 o pay) (okPart329196 o pay))) (Book.pair 329391 (Book.pair 329326 (okPart329263 o pay) (okPart329326 o pay)) (Book.pair 329461 (okPart329391 o pay) (okPart329461 o pay)))))

end MelissenBridge.Graphs.C10
