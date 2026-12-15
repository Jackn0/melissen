import T.Tab10.C9.Page600132
import T.Tab10.C9.Page600165
import T.Tab10.C9.Page600184
import T.Tab10.C9.Page600229
import T.Tab10.C9.Page600266
import T.Tab10.C9.Page600303
import T.Tab10.C9.Page600357
import T.Tab10.C9.Page600404
import T.Tab10.C9.Page600441
import T.Tab10.C9.Page600496
import T.Tab10.C9.Page600540
import T.Tab10.C9.Page600567
import T.Tab10.C9.Page600610
import T.Tab10.C9.Page600659
import T.Tab10.C9.Page600711
import T.Tab10.C9.Page600767

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub600132 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub600132.done (Solved 10 T B) :=
  (Book.pair 600441 (Book.pair 600266 (Book.pair 600184 (Book.pair 600165 (okPart600132 o pay) (okPart600165 o pay)) (Book.pair 600229 (okPart600184 o pay) (okPart600229 o pay))) (Book.pair 600357 (Book.pair 600303 (okPart600266 o pay) (okPart600303 o pay)) (Book.pair 600404 (okPart600357 o pay) (okPart600404 o pay)))) (Book.pair 600610 (Book.pair 600540 (Book.pair 600496 (okPart600441 o pay) (okPart600496 o pay)) (Book.pair 600567 (okPart600540 o pay) (okPart600567 o pay))) (Book.pair 600711 (Book.pair 600659 (okPart600610 o pay) (okPart600659 o pay)) (Book.pair 600767 (okPart600711 o pay) (okPart600767 o pay)))))

end MelissenBridge.Graphs.C10
