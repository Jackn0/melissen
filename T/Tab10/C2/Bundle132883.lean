import T.Tab10.C2.Page132883
import T.Tab10.C2.Page132941
import T.Tab10.C2.Page132992
import T.Tab10.C2.Page133033
import T.Tab10.C2.Page133068
import T.Tab10.C2.Page133106
import T.Tab10.C2.Page133176
import T.Tab10.C2.Page133247
import T.Tab10.C2.Page133319
import T.Tab10.C2.Page133371
import T.Tab10.C2.Page133424
import T.Tab10.C2.Page133501
import T.Tab10.C2.Page133566
import T.Tab10.C2.Page133636
import T.Tab10.C2.Page133705
import T.Tab10.C2.Page133768

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub132883 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub132883.done (Solved 10 T B) :=
  (Book.pair 133319 (Book.pair 133068 (Book.pair 132992 (Book.pair 132941 (okPart132883 o pay) (okPart132941 o pay)) (Book.pair 133033 (okPart132992 o pay) (okPart133033 o pay))) (Book.pair 133176 (Book.pair 133106 (okPart133068 o pay) (okPart133106 o pay)) (Book.pair 133247 (okPart133176 o pay) (okPart133247 o pay)))) (Book.pair 133566 (Book.pair 133424 (Book.pair 133371 (okPart133319 o pay) (okPart133371 o pay)) (Book.pair 133501 (okPart133424 o pay) (okPart133501 o pay))) (Book.pair 133705 (Book.pair 133636 (okPart133566 o pay) (okPart133636 o pay)) (Book.pair 133768 (okPart133705 o pay) (okPart133768 o pay)))))

end MelissenBridge.Graphs.C10
