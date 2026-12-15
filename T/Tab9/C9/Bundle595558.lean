import T.Tab9.C9.Page595558
import T.Tab9.C9.Page595589
import T.Tab9.C9.Page595624
import T.Tab9.C9.Page595657
import T.Tab9.C9.Page595685
import T.Tab9.C9.Page595715
import T.Tab9.C9.Page595751
import T.Tab9.C9.Page595771
import T.Tab9.C9.Page595800
import T.Tab9.C9.Page595849
import T.Tab9.C9.Page595899
import T.Tab9.C9.Page595946
import T.Tab9.C9.Page595985
import T.Tab9.C9.Page596029
import T.Tab9.C9.Page596068
import T.Tab9.C9.Page596104

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub595558 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub595558.done (Solved 9 T B) :=
  (Book.pair 595800 (Book.pair 595685 (Book.pair 595624 (Book.pair 595589 (okPart595558 o pay) (okPart595589 o pay)) (Book.pair 595657 (okPart595624 o pay) (okPart595657 o pay))) (Book.pair 595751 (Book.pair 595715 (okPart595685 o pay) (okPart595715 o pay)) (Book.pair 595771 (okPart595751 o pay) (okPart595771 o pay)))) (Book.pair 595985 (Book.pair 595899 (Book.pair 595849 (okPart595800 o pay) (okPart595849 o pay)) (Book.pair 595946 (okPart595899 o pay) (okPart595946 o pay))) (Book.pair 596068 (Book.pair 596029 (okPart595985 o pay) (okPart596029 o pay)) (Book.pair 596104 (okPart596068 o pay) (okPart596104 o pay)))))

end MelissenBridge.Graphs.C9
