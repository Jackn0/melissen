import T.Tab10.C10.Page660873
import T.Tab10.C10.Page660921
import T.Tab10.C10.Page660986
import T.Tab10.C10.Page661019
import T.Tab10.C10.Page661054
import T.Tab10.C10.Page661098
import T.Tab10.C10.Page661141
import T.Tab10.C10.Page661196
import T.Tab10.C10.Page661264
import T.Tab10.C10.Page661324
import T.Tab10.C10.Page661371
import T.Tab10.C10.Page661430
import T.Tab10.C10.Page661486
import T.Tab10.C10.Page661534
import T.Tab10.C10.Page661586
import T.Tab10.C10.Page661653

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub660873 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub660873.done (Solved 10 T B) :=
  (Book.pair 661264 (Book.pair 661054 (Book.pair 660986 (Book.pair 660921 (okPart660873 o pay) (okPart660921 o pay)) (Book.pair 661019 (okPart660986 o pay) (okPart661019 o pay))) (Book.pair 661141 (Book.pair 661098 (okPart661054 o pay) (okPart661098 o pay)) (Book.pair 661196 (okPart661141 o pay) (okPart661196 o pay)))) (Book.pair 661486 (Book.pair 661371 (Book.pair 661324 (okPart661264 o pay) (okPart661324 o pay)) (Book.pair 661430 (okPart661371 o pay) (okPart661430 o pay))) (Book.pair 661586 (Book.pair 661534 (okPart661486 o pay) (okPart661534 o pay)) (Book.pair 661653 (okPart661586 o pay) (okPart661653 o pay)))))

end MelissenBridge.Graphs.C10
