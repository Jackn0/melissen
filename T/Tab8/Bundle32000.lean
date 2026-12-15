import T.Tab8.Page32000
import T.Tab8.Page32040
import T.Tab8.Page32080
import T.Tab8.Page32120
import T.Tab8.Page32160
import T.Tab8.Page32200
import T.Tab8.Page32240
import T.Tab8.Page32280
import T.Tab8.Page32320
import T.Tab8.Page32360
import T.Tab8.Page32400
import T.Tab8.Page32440
import T.Tab8.Page32480
import T.Tab8.Page32520
import T.Tab8.Page32560
import T.Tab8.Page32600
import T.Tab8.Page32640
import T.Tab8.Page32680
import T.Tab8.Page32720
import T.Tab8.Page32760

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub32000 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub32000.done (Solved 8 T B) :=
  (Book.pair 32400 (Book.pair 32200 (Book.pair 32080 (Book.pair 32040 (okPart32000 o pay) (okPart32040 o pay)) (Book.pair 32120 (okPart32080 o pay) (Book.pair 32160 (okPart32120 o pay) (okPart32160 o pay)))) (Book.pair 32280 (Book.pair 32240 (okPart32200 o pay) (okPart32240 o pay)) (Book.pair 32320 (okPart32280 o pay) (Book.pair 32360 (okPart32320 o pay) (okPart32360 o pay))))) (Book.pair 32600 (Book.pair 32480 (Book.pair 32440 (okPart32400 o pay) (okPart32440 o pay)) (Book.pair 32520 (okPart32480 o pay) (Book.pair 32560 (okPart32520 o pay) (okPart32560 o pay)))) (Book.pair 32680 (Book.pair 32640 (okPart32600 o pay) (okPart32640 o pay)) (Book.pair 32720 (okPart32680 o pay) (Book.pair 32760 (okPart32720 o pay) (okPart32760 o pay))))))

end MelissenBridge.Graphs.C8
