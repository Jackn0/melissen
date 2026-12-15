import T.Tab10.C2.Page131965
import T.Tab10.C2.Page132023
import T.Tab10.C2.Page132072
import T.Tab10.C2.Page132140
import T.Tab10.C2.Page132227
import T.Tab10.C2.Page132305
import T.Tab10.C2.Page132359
import T.Tab10.C2.Page132408
import T.Tab10.C2.Page132480
import T.Tab10.C2.Page132531
import T.Tab10.C2.Page132552
import T.Tab10.C2.Page132605
import T.Tab10.C2.Page132664
import T.Tab10.C2.Page132717
import T.Tab10.C2.Page132773
import T.Tab10.C2.Page132824

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub131965 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub131965.done (Solved 10 T B) :=
  (Book.pair 132480 (Book.pair 132227 (Book.pair 132072 (Book.pair 132023 (okPart131965 o pay) (okPart132023 o pay)) (Book.pair 132140 (okPart132072 o pay) (okPart132140 o pay))) (Book.pair 132359 (Book.pair 132305 (okPart132227 o pay) (okPart132305 o pay)) (Book.pair 132408 (okPart132359 o pay) (okPart132408 o pay)))) (Book.pair 132664 (Book.pair 132552 (Book.pair 132531 (okPart132480 o pay) (okPart132531 o pay)) (Book.pair 132605 (okPart132552 o pay) (okPart132605 o pay))) (Book.pair 132773 (Book.pair 132717 (okPart132664 o pay) (okPart132717 o pay)) (Book.pair 132824 (okPart132773 o pay) (okPart132824 o pay)))))

end MelissenBridge.Graphs.C10
