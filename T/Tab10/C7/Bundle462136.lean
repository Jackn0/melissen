import T.Tab10.C7.Page462136
import T.Tab10.C7.Page462202
import T.Tab10.C7.Page462267
import T.Tab10.C7.Page462304
import T.Tab10.C7.Page462349
import T.Tab10.C7.Page462391
import T.Tab10.C7.Page462433
import T.Tab10.C7.Page462471
import T.Tab10.C7.Page462507
import T.Tab10.C7.Page462538
import T.Tab10.C7.Page462577
import T.Tab10.C7.Page462614
import T.Tab10.C7.Page462653
import T.Tab10.C7.Page462696
import T.Tab10.C7.Page462737
import T.Tab10.C7.Page462772

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub462136 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub462136.done (Solved 10 T B) :=
  (Book.pair 462507 (Book.pair 462349 (Book.pair 462267 (Book.pair 462202 (okPart462136 o pay) (okPart462202 o pay)) (Book.pair 462304 (okPart462267 o pay) (okPart462304 o pay))) (Book.pair 462433 (Book.pair 462391 (okPart462349 o pay) (okPart462391 o pay)) (Book.pair 462471 (okPart462433 o pay) (okPart462471 o pay)))) (Book.pair 462653 (Book.pair 462577 (Book.pair 462538 (okPart462507 o pay) (okPart462538 o pay)) (Book.pair 462614 (okPart462577 o pay) (okPart462614 o pay))) (Book.pair 462737 (Book.pair 462696 (okPart462653 o pay) (okPart462696 o pay)) (Book.pair 462772 (okPart462737 o pay) (okPart462772 o pay)))))

end MelissenBridge.Graphs.C10
