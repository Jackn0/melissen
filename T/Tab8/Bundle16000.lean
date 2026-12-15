import T.Tab8.Page16000
import T.Tab8.Page16040
import T.Tab8.Page16080
import T.Tab8.Page16120
import T.Tab8.Page16160
import T.Tab8.Page16200
import T.Tab8.Page16240
import T.Tab8.Page16280
import T.Tab8.Page16320
import T.Tab8.Page16360
import T.Tab8.Page16400
import T.Tab8.Page16440
import T.Tab8.Page16480
import T.Tab8.Page16520
import T.Tab8.Page16560
import T.Tab8.Page16600
import T.Tab8.Page16640
import T.Tab8.Page16680
import T.Tab8.Page16720
import T.Tab8.Page16760

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub16000 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub16000.done (Solved 8 T B) :=
  (Book.pair 16400 (Book.pair 16200 (Book.pair 16080 (Book.pair 16040 (okPart16000 o pay) (okPart16040 o pay)) (Book.pair 16120 (okPart16080 o pay) (Book.pair 16160 (okPart16120 o pay) (okPart16160 o pay)))) (Book.pair 16280 (Book.pair 16240 (okPart16200 o pay) (okPart16240 o pay)) (Book.pair 16320 (okPart16280 o pay) (Book.pair 16360 (okPart16320 o pay) (okPart16360 o pay))))) (Book.pair 16600 (Book.pair 16480 (Book.pair 16440 (okPart16400 o pay) (okPart16440 o pay)) (Book.pair 16520 (okPart16480 o pay) (Book.pair 16560 (okPart16520 o pay) (okPart16560 o pay)))) (Book.pair 16680 (Book.pair 16640 (okPart16600 o pay) (okPart16640 o pay)) (Book.pair 16720 (okPart16680 o pay) (Book.pair 16760 (okPart16720 o pay) (okPart16760 o pay))))))

end MelissenBridge.Graphs.C8
