import T.Tab10.C4.Page262144
import T.Tab10.C4.Page262200
import T.Tab10.C4.Page262266
import T.Tab10.C4.Page262325
import T.Tab10.C4.Page262383
import T.Tab10.C4.Page262448
import T.Tab10.C4.Page262512
import T.Tab10.C4.Page262585
import T.Tab10.C4.Page262649
import T.Tab10.C4.Page262686
import T.Tab10.C4.Page262726
import T.Tab10.C4.Page262775
import T.Tab10.C4.Page262830
import T.Tab10.C4.Page262903
import T.Tab10.C4.Page262958
import T.Tab10.C4.Page263005

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub262144 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub262144.done (Solved 10 T B) :=
  (Book.pair 262649 (Book.pair 262383 (Book.pair 262266 (Book.pair 262200 (okPart262144 o pay) (okPart262200 o pay)) (Book.pair 262325 (okPart262266 o pay) (okPart262325 o pay))) (Book.pair 262512 (Book.pair 262448 (okPart262383 o pay) (okPart262448 o pay)) (Book.pair 262585 (okPart262512 o pay) (okPart262585 o pay)))) (Book.pair 262830 (Book.pair 262726 (Book.pair 262686 (okPart262649 o pay) (okPart262686 o pay)) (Book.pair 262775 (okPart262726 o pay) (okPart262775 o pay))) (Book.pair 262958 (Book.pair 262903 (okPart262830 o pay) (okPart262903 o pay)) (Book.pair 263005 (okPart262958 o pay) (okPart263005 o pay)))))

end MelissenBridge.Graphs.C10
