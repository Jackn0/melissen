import T.Tab10.C9.Page595038
import T.Tab10.C9.Page595085
import T.Tab10.C9.Page595136
import T.Tab10.C9.Page595186
import T.Tab10.C9.Page595232
import T.Tab10.C9.Page595272
import T.Tab10.C9.Page595311
import T.Tab10.C9.Page595347
import T.Tab10.C9.Page595396
import T.Tab10.C9.Page595453
import T.Tab10.C9.Page595521
import T.Tab10.C9.Page595580
import T.Tab10.C9.Page595628
import T.Tab10.C9.Page595691
import T.Tab10.C9.Page595751
import T.Tab10.C9.Page595847

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub595038 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub595038.done (Solved 10 T B) :=
  (Book.pair 595396 (Book.pair 595232 (Book.pair 595136 (Book.pair 595085 (okPart595038 o pay) (okPart595085 o pay)) (Book.pair 595186 (okPart595136 o pay) (okPart595186 o pay))) (Book.pair 595311 (Book.pair 595272 (okPart595232 o pay) (okPart595272 o pay)) (Book.pair 595347 (okPart595311 o pay) (okPart595347 o pay)))) (Book.pair 595628 (Book.pair 595521 (Book.pair 595453 (okPart595396 o pay) (okPart595453 o pay)) (Book.pair 595580 (okPart595521 o pay) (okPart595580 o pay))) (Book.pair 595751 (Book.pair 595691 (okPart595628 o pay) (okPart595691 o pay)) (Book.pair 595847 (okPart595751 o pay) (okPart595847 o pay)))))

end MelissenBridge.Graphs.C10
