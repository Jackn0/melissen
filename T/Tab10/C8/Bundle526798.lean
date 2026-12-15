import T.Tab10.C8.Page526798
import T.Tab10.C8.Page526845
import T.Tab10.C8.Page526897
import T.Tab10.C8.Page526948
import T.Tab10.C8.Page526984
import T.Tab10.C8.Page527034
import T.Tab10.C8.Page527109
import T.Tab10.C8.Page527166
import T.Tab10.C8.Page527221
import T.Tab10.C8.Page527291
import T.Tab10.C8.Page527324
import T.Tab10.C8.Page527363
import T.Tab10.C8.Page527418
import T.Tab10.C8.Page527470
import T.Tab10.C8.Page527522
import T.Tab10.C8.Page527573

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub526798 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub526798.done (Solved 10 T B) :=
  (Book.pair 527221 (Book.pair 526984 (Book.pair 526897 (Book.pair 526845 (okPart526798 o pay) (okPart526845 o pay)) (Book.pair 526948 (okPart526897 o pay) (okPart526948 o pay))) (Book.pair 527109 (Book.pair 527034 (okPart526984 o pay) (okPart527034 o pay)) (Book.pair 527166 (okPart527109 o pay) (okPart527166 o pay)))) (Book.pair 527418 (Book.pair 527324 (Book.pair 527291 (okPart527221 o pay) (okPart527291 o pay)) (Book.pair 527363 (okPart527324 o pay) (okPart527363 o pay))) (Book.pair 527522 (Book.pair 527470 (okPart527418 o pay) (okPart527470 o pay)) (Book.pair 527573 (okPart527522 o pay) (okPart527573 o pay)))))

end MelissenBridge.Graphs.C10
