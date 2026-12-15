import T.Tab10.C7.Page465958
import T.Tab10.C7.Page466024
import T.Tab10.C7.Page466076
import T.Tab10.C7.Page466126
import T.Tab10.C7.Page466172
import T.Tab10.C7.Page466227
import T.Tab10.C7.Page466278
import T.Tab10.C7.Page466328
import T.Tab10.C7.Page466388
import T.Tab10.C7.Page466430
import T.Tab10.C7.Page466468
import T.Tab10.C7.Page466505
import T.Tab10.C7.Page466552
import T.Tab10.C7.Page466600
import T.Tab10.C7.Page466652
import T.Tab10.C7.Page466710

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub465958 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub465958.done (Solved 10 T B) :=
  (Book.pair 466388 (Book.pair 466172 (Book.pair 466076 (Book.pair 466024 (okPart465958 o pay) (okPart466024 o pay)) (Book.pair 466126 (okPart466076 o pay) (okPart466126 o pay))) (Book.pair 466278 (Book.pair 466227 (okPart466172 o pay) (okPart466227 o pay)) (Book.pair 466328 (okPart466278 o pay) (okPart466328 o pay)))) (Book.pair 466552 (Book.pair 466468 (Book.pair 466430 (okPart466388 o pay) (okPart466430 o pay)) (Book.pair 466505 (okPart466468 o pay) (okPart466505 o pay))) (Book.pair 466652 (Book.pair 466600 (okPart466552 o pay) (okPart466600 o pay)) (Book.pair 466710 (okPart466652 o pay) (okPart466710 o pay)))))

end MelissenBridge.Graphs.C10
