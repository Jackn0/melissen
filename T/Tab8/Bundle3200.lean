import T.Tab8.Page3200
import T.Tab8.Page3240
import T.Tab8.Page3280
import T.Tab8.Page3320
import T.Tab8.Page3360
import T.Tab8.Page3400
import T.Tab8.Page3440
import T.Tab8.Page3480
import T.Tab8.Page3520
import T.Tab8.Page3560
import T.Tab8.Page3600
import T.Tab8.Page3640
import T.Tab8.Page3680
import T.Tab8.Page3720
import T.Tab8.Page3760
import T.Tab8.Page3800
import T.Tab8.Page3840
import T.Tab8.Page3880
import T.Tab8.Page3920
import T.Tab8.Page3960

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub3200 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub3200.done (Solved 8 T B) :=
  (Book.pair 3600 (Book.pair 3400 (Book.pair 3280 (Book.pair 3240 (okPart3200 o pay) (okPart3240 o pay)) (Book.pair 3320 (okPart3280 o pay) (Book.pair 3360 (okPart3320 o pay) (okPart3360 o pay)))) (Book.pair 3480 (Book.pair 3440 (okPart3400 o pay) (okPart3440 o pay)) (Book.pair 3520 (okPart3480 o pay) (Book.pair 3560 (okPart3520 o pay) (okPart3560 o pay))))) (Book.pair 3800 (Book.pair 3680 (Book.pair 3640 (okPart3600 o pay) (okPart3640 o pay)) (Book.pair 3720 (okPart3680 o pay) (Book.pair 3760 (okPart3720 o pay) (okPart3760 o pay)))) (Book.pair 3880 (Book.pair 3840 (okPart3800 o pay) (okPart3840 o pay)) (Book.pair 3920 (okPart3880 o pay) (Book.pair 3960 (okPart3920 o pay) (okPart3960 o pay))))))

end MelissenBridge.Graphs.C8
