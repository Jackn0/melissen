import T.Tab10.C1.Page72110
import T.Tab10.C1.Page72155
import T.Tab10.C1.Page72191
import T.Tab10.C1.Page72239
import T.Tab10.C1.Page72309
import T.Tab10.C1.Page72369
import T.Tab10.C1.Page72426
import T.Tab10.C1.Page72492
import T.Tab10.C1.Page72572
import T.Tab10.C1.Page72635
import T.Tab10.C1.Page72696
import T.Tab10.C1.Page72732
import T.Tab10.C1.Page72786
import T.Tab10.C1.Page72856
import T.Tab10.C1.Page72920
import T.Tab10.C1.Page72977

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub72110 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub72110.done (Solved 10 T B) :=
  (Book.pair 72572 (Book.pair 72309 (Book.pair 72191 (Book.pair 72155 (okPart72110 o pay) (okPart72155 o pay)) (Book.pair 72239 (okPart72191 o pay) (okPart72239 o pay))) (Book.pair 72426 (Book.pair 72369 (okPart72309 o pay) (okPart72369 o pay)) (Book.pair 72492 (okPart72426 o pay) (okPart72492 o pay)))) (Book.pair 72786 (Book.pair 72696 (Book.pair 72635 (okPart72572 o pay) (okPart72635 o pay)) (Book.pair 72732 (okPart72696 o pay) (okPart72732 o pay))) (Book.pair 72920 (Book.pair 72856 (okPart72786 o pay) (okPart72856 o pay)) (Book.pair 72977 (okPart72920 o pay) (okPart72977 o pay)))))

end MelissenBridge.Graphs.C10
