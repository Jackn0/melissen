import T.Tab10.C5.Page335611
import T.Tab10.C5.Page335675
import T.Tab10.C5.Page335741
import T.Tab10.C5.Page335805
import T.Tab10.C5.Page335880
import T.Tab10.C5.Page335950
import T.Tab10.C5.Page336021
import T.Tab10.C5.Page336089
import T.Tab10.C5.Page336155
import T.Tab10.C5.Page336206
import T.Tab10.C5.Page336252
import T.Tab10.C5.Page336291
import T.Tab10.C5.Page336345
import T.Tab10.C5.Page336406
import T.Tab10.C5.Page336459
import T.Tab10.C5.Page336504

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub335611 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub335611.done (Solved 10 T B) :=
  (Book.pair 336155 (Book.pair 335880 (Book.pair 335741 (Book.pair 335675 (okPart335611 o pay) (okPart335675 o pay)) (Book.pair 335805 (okPart335741 o pay) (okPart335805 o pay))) (Book.pair 336021 (Book.pair 335950 (okPart335880 o pay) (okPart335950 o pay)) (Book.pair 336089 (okPart336021 o pay) (okPart336089 o pay)))) (Book.pair 336345 (Book.pair 336252 (Book.pair 336206 (okPart336155 o pay) (okPart336206 o pay)) (Book.pair 336291 (okPart336252 o pay) (okPart336291 o pay))) (Book.pair 336459 (Book.pair 336406 (okPart336345 o pay) (okPart336406 o pay)) (Book.pair 336504 (okPart336459 o pay) (okPart336504 o pay)))))

end MelissenBridge.Graphs.C10
