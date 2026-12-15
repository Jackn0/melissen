import T.Tab8.Page12000
import T.Tab8.Page12040
import T.Tab8.Page12080
import T.Tab8.Page12120
import T.Tab8.Page12160
import T.Tab8.Page12200
import T.Tab8.Page12240
import T.Tab8.Page12280
import T.Tab8.Page12320
import T.Tab8.Page12360
import T.Tab8.Page12400
import T.Tab8.Page12440
import T.Tab8.Page12480
import T.Tab8.Page12520
import T.Tab8.Page12560
import T.Tab8.Page12600
import T.Tab8.Page12640
import T.Tab8.Page12680
import T.Tab8.Page12720
import T.Tab8.Page12760

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub12000 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub12000.done (Solved 8 T B) :=
  (Book.pair 12400 (Book.pair 12200 (Book.pair 12080 (Book.pair 12040 (okPart12000 o pay) (okPart12040 o pay)) (Book.pair 12120 (okPart12080 o pay) (Book.pair 12160 (okPart12120 o pay) (okPart12160 o pay)))) (Book.pair 12280 (Book.pair 12240 (okPart12200 o pay) (okPart12240 o pay)) (Book.pair 12320 (okPart12280 o pay) (Book.pair 12360 (okPart12320 o pay) (okPart12360 o pay))))) (Book.pair 12600 (Book.pair 12480 (Book.pair 12440 (okPart12400 o pay) (okPart12440 o pay)) (Book.pair 12520 (okPart12480 o pay) (Book.pair 12560 (okPart12520 o pay) (okPart12560 o pay)))) (Book.pair 12680 (Book.pair 12640 (okPart12600 o pay) (okPart12640 o pay)) (Book.pair 12720 (okPart12680 o pay) (Book.pair 12760 (okPart12720 o pay) (okPart12760 o pay))))))

end MelissenBridge.Graphs.C8
