import T.Tab8.Page15200
import T.Tab8.Page15240
import T.Tab8.Page15280
import T.Tab8.Page15320
import T.Tab8.Page15360
import T.Tab8.Page15400
import T.Tab8.Page15440
import T.Tab8.Page15480
import T.Tab8.Page15520
import T.Tab8.Page15560
import T.Tab8.Page15600
import T.Tab8.Page15640
import T.Tab8.Page15680
import T.Tab8.Page15720
import T.Tab8.Page15760
import T.Tab8.Page15800
import T.Tab8.Page15840
import T.Tab8.Page15880
import T.Tab8.Page15920
import T.Tab8.Page15960

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub15200 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub15200.done (Solved 8 T B) :=
  (Book.pair 15600 (Book.pair 15400 (Book.pair 15280 (Book.pair 15240 (okPart15200 o pay) (okPart15240 o pay)) (Book.pair 15320 (okPart15280 o pay) (Book.pair 15360 (okPart15320 o pay) (okPart15360 o pay)))) (Book.pair 15480 (Book.pair 15440 (okPart15400 o pay) (okPart15440 o pay)) (Book.pair 15520 (okPart15480 o pay) (Book.pair 15560 (okPart15520 o pay) (okPart15560 o pay))))) (Book.pair 15800 (Book.pair 15680 (Book.pair 15640 (okPart15600 o pay) (okPart15640 o pay)) (Book.pair 15720 (okPart15680 o pay) (Book.pair 15760 (okPart15720 o pay) (okPart15760 o pay)))) (Book.pair 15880 (Book.pair 15840 (okPart15800 o pay) (okPart15840 o pay)) (Book.pair 15920 (okPart15880 o pay) (Book.pair 15960 (okPart15920 o pay) (okPart15960 o pay))))))

end MelissenBridge.Graphs.C8
