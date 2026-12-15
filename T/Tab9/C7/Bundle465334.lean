import T.Tab9.C7.Page465334
import T.Tab9.C7.Page465380
import T.Tab9.C7.Page465426
import T.Tab9.C7.Page465471
import T.Tab9.C7.Page465516
import T.Tab9.C7.Page465564
import T.Tab9.C7.Page465609
import T.Tab9.C7.Page465640
import T.Tab9.C7.Page465672
import T.Tab9.C7.Page465717
import T.Tab9.C7.Page465772
import T.Tab9.C7.Page465826
import T.Tab9.C7.Page465881
import T.Tab9.C7.Page465953
import T.Tab9.C7.Page466019
import T.Tab9.C7.Page466089

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub465334 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub465334.done (Solved 9 T B) :=
  (Book.pair 465672 (Book.pair 465516 (Book.pair 465426 (Book.pair 465380 (okPart465334 o pay) (okPart465380 o pay)) (Book.pair 465471 (okPart465426 o pay) (okPart465471 o pay))) (Book.pair 465609 (Book.pair 465564 (okPart465516 o pay) (okPart465564 o pay)) (Book.pair 465640 (okPart465609 o pay) (okPart465640 o pay)))) (Book.pair 465881 (Book.pair 465772 (Book.pair 465717 (okPart465672 o pay) (okPart465717 o pay)) (Book.pair 465826 (okPart465772 o pay) (okPart465826 o pay))) (Book.pair 466019 (Book.pair 465953 (okPart465881 o pay) (okPart465953 o pay)) (Book.pair 466089 (okPart466019 o pay) (okPart466089 o pay)))))

end MelissenBridge.Graphs.C9
