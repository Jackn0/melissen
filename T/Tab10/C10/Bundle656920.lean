import T.Tab10.C10.Page656920
import T.Tab10.C10.Page656976
import T.Tab10.C10.Page657018
import T.Tab10.C10.Page657061
import T.Tab10.C10.Page657100
import T.Tab10.C10.Page657150
import T.Tab10.C10.Page657195
import T.Tab10.C10.Page657252
import T.Tab10.C10.Page657308
import T.Tab10.C10.Page657365
import T.Tab10.C10.Page657418
import T.Tab10.C10.Page657467
import T.Tab10.C10.Page657508
import T.Tab10.C10.Page657549
import T.Tab10.C10.Page657598
import T.Tab10.C10.Page657644

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub656920 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub656920.done (Solved 10 T B) :=
  (Book.pair 657308 (Book.pair 657100 (Book.pair 657018 (Book.pair 656976 (okPart656920 o pay) (okPart656976 o pay)) (Book.pair 657061 (okPart657018 o pay) (okPart657061 o pay))) (Book.pair 657195 (Book.pair 657150 (okPart657100 o pay) (okPart657150 o pay)) (Book.pair 657252 (okPart657195 o pay) (okPart657252 o pay)))) (Book.pair 657508 (Book.pair 657418 (Book.pair 657365 (okPart657308 o pay) (okPart657365 o pay)) (Book.pair 657467 (okPart657418 o pay) (okPart657467 o pay))) (Book.pair 657598 (Book.pair 657549 (okPart657508 o pay) (okPart657549 o pay)) (Book.pair 657644 (okPart657598 o pay) (okPart657644 o pay)))))

end MelissenBridge.Graphs.C10
