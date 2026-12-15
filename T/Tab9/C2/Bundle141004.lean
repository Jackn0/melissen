import T.Tab9.C2.Page141004
import T.Tab9.C2.Page141039
import T.Tab9.C2.Page141071
import T.Tab9.C2.Page141108
import T.Tab9.C2.Page141148
import T.Tab9.C2.Page141192
import T.Tab9.C2.Page141235
import T.Tab9.C2.Page141289
import T.Tab9.C2.Page141353
import T.Tab9.C2.Page141411
import T.Tab9.C2.Page141472
import T.Tab9.C2.Page141516
import T.Tab9.C2.Page141559
import T.Tab9.C2.Page141600
import T.Tab9.C2.Page141642
import T.Tab9.C2.Page141664

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub141004 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub141004.done (Solved 9 T B) :=
  (Book.pair 141353 (Book.pair 141148 (Book.pair 141071 (Book.pair 141039 (okPart141004 o pay) (okPart141039 o pay)) (Book.pair 141108 (okPart141071 o pay) (okPart141108 o pay))) (Book.pair 141235 (Book.pair 141192 (okPart141148 o pay) (okPart141192 o pay)) (Book.pair 141289 (okPart141235 o pay) (okPart141289 o pay)))) (Book.pair 141559 (Book.pair 141472 (Book.pair 141411 (okPart141353 o pay) (okPart141411 o pay)) (Book.pair 141516 (okPart141472 o pay) (okPart141516 o pay))) (Book.pair 141642 (Book.pair 141600 (okPart141559 o pay) (okPart141600 o pay)) (Book.pair 141664 (okPart141642 o pay) (okPart141664 o pay)))))

end MelissenBridge.Graphs.C9
