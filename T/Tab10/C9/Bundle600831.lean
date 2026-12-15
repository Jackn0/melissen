import T.Tab10.C9.Page600831
import T.Tab10.C9.Page600879
import T.Tab10.C9.Page600926
import T.Tab10.C9.Page600991
import T.Tab10.C9.Page601057
import T.Tab10.C9.Page601108
import T.Tab10.C9.Page601149
import T.Tab10.C9.Page601209
import T.Tab10.C9.Page601267
import T.Tab10.C9.Page601318
import T.Tab10.C9.Page601367
import T.Tab10.C9.Page601413
import T.Tab10.C9.Page601466
import T.Tab10.C9.Page601520
import T.Tab10.C9.Page601575
import T.Tab10.C9.Page601625

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub600831 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub600831.done (Solved 10 T B) :=
  (Book.pair 601267 (Book.pair 601057 (Book.pair 600926 (Book.pair 600879 (okPart600831 o pay) (okPart600879 o pay)) (Book.pair 600991 (okPart600926 o pay) (okPart600991 o pay))) (Book.pair 601149 (Book.pair 601108 (okPart601057 o pay) (okPart601108 o pay)) (Book.pair 601209 (okPart601149 o pay) (okPart601209 o pay)))) (Book.pair 601466 (Book.pair 601367 (Book.pair 601318 (okPart601267 o pay) (okPart601318 o pay)) (Book.pair 601413 (okPart601367 o pay) (okPart601413 o pay))) (Book.pair 601575 (Book.pair 601520 (okPart601466 o pay) (okPart601520 o pay)) (Book.pair 601625 (okPart601575 o pay) (okPart601625 o pay)))))

end MelissenBridge.Graphs.C10
