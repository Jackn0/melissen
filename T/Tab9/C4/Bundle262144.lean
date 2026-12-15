import T.Tab9.C4.Page262144
import T.Tab9.C4.Page262180
import T.Tab9.C4.Page262215
import T.Tab9.C4.Page262251
import T.Tab9.C4.Page262291
import T.Tab9.C4.Page262344
import T.Tab9.C4.Page262388
import T.Tab9.C4.Page262433
import T.Tab9.C4.Page262472
import T.Tab9.C4.Page262512
import T.Tab9.C4.Page262549
import T.Tab9.C4.Page262598
import T.Tab9.C4.Page262634
import T.Tab9.C4.Page262663
import T.Tab9.C4.Page262701
import T.Tab9.C4.Page262730

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub262144 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub262144.done (Solved 9 T B) :=
  (Book.pair 262472 (Book.pair 262291 (Book.pair 262215 (Book.pair 262180 (okPart262144 o pay) (okPart262180 o pay)) (Book.pair 262251 (okPart262215 o pay) (okPart262251 o pay))) (Book.pair 262388 (Book.pair 262344 (okPart262291 o pay) (okPart262344 o pay)) (Book.pair 262433 (okPart262388 o pay) (okPart262433 o pay)))) (Book.pair 262634 (Book.pair 262549 (Book.pair 262512 (okPart262472 o pay) (okPart262512 o pay)) (Book.pair 262598 (okPart262549 o pay) (okPart262598 o pay))) (Book.pair 262701 (Book.pair 262663 (okPart262634 o pay) (okPart262663 o pay)) (Book.pair 262730 (okPart262701 o pay) (okPart262730 o pay)))))

end MelissenBridge.Graphs.C9
