import T.Tab10.C8.Page532855
import T.Tab10.C8.Page532917
import T.Tab10.C8.Page532969
import T.Tab10.C8.Page533027
import T.Tab10.C8.Page533086
import T.Tab10.C8.Page533130
import T.Tab10.C8.Page533164
import T.Tab10.C8.Page533201
import T.Tab10.C8.Page533246
import T.Tab10.C8.Page533287
import T.Tab10.C8.Page533333
import T.Tab10.C8.Page533374
import T.Tab10.C8.Page533435
import T.Tab10.C8.Page533494
import T.Tab10.C8.Page533556
import T.Tab10.C8.Page533613

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub532855 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub532855.done (Solved 10 T B) :=
  (Book.pair 533246 (Book.pair 533086 (Book.pair 532969 (Book.pair 532917 (okPart532855 o pay) (okPart532917 o pay)) (Book.pair 533027 (okPart532969 o pay) (okPart533027 o pay))) (Book.pair 533164 (Book.pair 533130 (okPart533086 o pay) (okPart533130 o pay)) (Book.pair 533201 (okPart533164 o pay) (okPart533201 o pay)))) (Book.pair 533435 (Book.pair 533333 (Book.pair 533287 (okPart533246 o pay) (okPart533287 o pay)) (Book.pair 533374 (okPart533333 o pay) (okPart533374 o pay))) (Book.pair 533556 (Book.pair 533494 (okPart533435 o pay) (okPart533494 o pay)) (Book.pair 533613 (okPart533556 o pay) (okPart533613 o pay)))))

end MelissenBridge.Graphs.C10
