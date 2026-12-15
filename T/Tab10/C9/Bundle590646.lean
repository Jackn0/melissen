import T.Tab10.C9.Page590646
import T.Tab10.C9.Page590683
import T.Tab10.C9.Page590722
import T.Tab10.C9.Page590778
import T.Tab10.C9.Page590831
import T.Tab10.C9.Page590869
import T.Tab10.C9.Page590919
import T.Tab10.C9.Page590971
import T.Tab10.C9.Page591020
import T.Tab10.C9.Page591064
import T.Tab10.C9.Page591103
import T.Tab10.C9.Page591145
import T.Tab10.C9.Page591192
import T.Tab10.C9.Page591233
import T.Tab10.C9.Page591296
import T.Tab10.C9.Page591347

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub590646 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub590646.done (Solved 10 T B) :=
  (Book.pair 591020 (Book.pair 590831 (Book.pair 590722 (Book.pair 590683 (okPart590646 o pay) (okPart590683 o pay)) (Book.pair 590778 (okPart590722 o pay) (okPart590778 o pay))) (Book.pair 590919 (Book.pair 590869 (okPart590831 o pay) (okPart590869 o pay)) (Book.pair 590971 (okPart590919 o pay) (okPart590971 o pay)))) (Book.pair 591192 (Book.pair 591103 (Book.pair 591064 (okPart591020 o pay) (okPart591064 o pay)) (Book.pair 591145 (okPart591103 o pay) (okPart591145 o pay))) (Book.pair 591296 (Book.pair 591233 (okPart591192 o pay) (okPart591233 o pay)) (Book.pair 591347 (okPart591296 o pay) (okPart591347 o pay)))))

end MelissenBridge.Graphs.C10
