import T.Tab10.C0.Page7212
import T.Tab10.C0.Page7276
import T.Tab10.C0.Page7333
import T.Tab10.C0.Page7389
import T.Tab10.C0.Page7442
import T.Tab10.C0.Page7495
import T.Tab10.C0.Page7556
import T.Tab10.C0.Page7628
import T.Tab10.C0.Page7687
import T.Tab10.C0.Page7741
import T.Tab10.C0.Page7817
import T.Tab10.C0.Page7886
import T.Tab10.C0.Page7947
import T.Tab10.C0.Page8017
import T.Tab10.C0.Page8084
import T.Tab10.C0.Page8152

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub7212 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub7212.done (Solved 10 T B) :=
  (Book.pair 7687 (Book.pair 7442 (Book.pair 7333 (Book.pair 7276 (okPart7212 o pay) (okPart7276 o pay)) (Book.pair 7389 (okPart7333 o pay) (okPart7389 o pay))) (Book.pair 7556 (Book.pair 7495 (okPart7442 o pay) (okPart7495 o pay)) (Book.pair 7628 (okPart7556 o pay) (okPart7628 o pay)))) (Book.pair 7947 (Book.pair 7817 (Book.pair 7741 (okPart7687 o pay) (okPart7741 o pay)) (Book.pair 7886 (okPart7817 o pay) (okPart7886 o pay))) (Book.pair 8084 (Book.pair 8017 (okPart7947 o pay) (okPart8017 o pay)) (Book.pair 8152 (okPart8084 o pay) (okPart8152 o pay)))))

end MelissenBridge.Graphs.C10
