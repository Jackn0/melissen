import T.Tab9.C1.Page83319
import T.Tab9.C1.Page83361
import T.Tab9.C1.Page83401
import T.Tab9.C1.Page83437
import T.Tab9.C1.Page83476
import T.Tab9.C1.Page83522
import T.Tab9.C1.Page83587
import T.Tab9.C1.Page83651
import T.Tab9.C1.Page83715
import T.Tab9.C1.Page83775
import T.Tab9.C1.Page83832
import T.Tab9.C1.Page83881
import T.Tab9.C1.Page83933
import T.Tab9.C1.Page83991
import T.Tab9.C1.Page84046
import T.Tab9.C1.Page84093

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub83319 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub83319.done (Solved 9 T B) :=
  (Book.pair 83715 (Book.pair 83476 (Book.pair 83401 (Book.pair 83361 (okPart83319 o pay) (okPart83361 o pay)) (Book.pair 83437 (okPart83401 o pay) (okPart83437 o pay))) (Book.pair 83587 (Book.pair 83522 (okPart83476 o pay) (okPart83522 o pay)) (Book.pair 83651 (okPart83587 o pay) (okPart83651 o pay)))) (Book.pair 83933 (Book.pair 83832 (Book.pair 83775 (okPart83715 o pay) (okPart83775 o pay)) (Book.pair 83881 (okPart83832 o pay) (okPart83881 o pay))) (Book.pair 84046 (Book.pair 83991 (okPart83933 o pay) (okPart83991 o pay)) (Book.pair 84093 (okPart84046 o pay) (okPart84093 o pay)))))

end MelissenBridge.Graphs.C9
