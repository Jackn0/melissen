import T.Tab10.C5.Page331213
import T.Tab10.C5.Page331289
import T.Tab10.C5.Page331351
import T.Tab10.C5.Page331402
import T.Tab10.C5.Page331462
import T.Tab10.C5.Page331531
import T.Tab10.C5.Page331581
import T.Tab10.C5.Page331632
import T.Tab10.C5.Page331677
import T.Tab10.C5.Page331745
import T.Tab10.C5.Page331807
import T.Tab10.C5.Page331874
import T.Tab10.C5.Page331933
import T.Tab10.C5.Page331985
import T.Tab10.C5.Page332038
import T.Tab10.C5.Page332103

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub331213 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub331213.done (Solved 10 T B) :=
  (Book.pair 331677 (Book.pair 331462 (Book.pair 331351 (Book.pair 331289 (okPart331213 o pay) (okPart331289 o pay)) (Book.pair 331402 (okPart331351 o pay) (okPart331402 o pay))) (Book.pair 331581 (Book.pair 331531 (okPart331462 o pay) (okPart331531 o pay)) (Book.pair 331632 (okPart331581 o pay) (okPart331632 o pay)))) (Book.pair 331933 (Book.pair 331807 (Book.pair 331745 (okPart331677 o pay) (okPart331745 o pay)) (Book.pair 331874 (okPart331807 o pay) (okPart331874 o pay))) (Book.pair 332038 (Book.pair 331985 (okPart331933 o pay) (okPart331985 o pay)) (Book.pair 332103 (okPart332038 o pay) (okPart332103 o pay)))))

end MelissenBridge.Graphs.C10
