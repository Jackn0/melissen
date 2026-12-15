import T.Tab8.Page800
import T.Tab8.Page840
import T.Tab8.Page880
import T.Tab8.Page920
import T.Tab8.Page960
import T.Tab8.Page1000
import T.Tab8.Page1040
import T.Tab8.Page1080
import T.Tab8.Page1120
import T.Tab8.Page1160
import T.Tab8.Page1200
import T.Tab8.Page1240
import T.Tab8.Page1280
import T.Tab8.Page1320
import T.Tab8.Page1360
import T.Tab8.Page1400
import T.Tab8.Page1440
import T.Tab8.Page1480
import T.Tab8.Page1520
import T.Tab8.Page1560

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub800 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub800.done (Solved 8 T B) :=
  (Book.pair 1200 (Book.pair 1000 (Book.pair 880 (Book.pair 840 (okPart800 o pay) (okPart840 o pay)) (Book.pair 920 (okPart880 o pay) (Book.pair 960 (okPart920 o pay) (okPart960 o pay)))) (Book.pair 1080 (Book.pair 1040 (okPart1000 o pay) (okPart1040 o pay)) (Book.pair 1120 (okPart1080 o pay) (Book.pair 1160 (okPart1120 o pay) (okPart1160 o pay))))) (Book.pair 1400 (Book.pair 1280 (Book.pair 1240 (okPart1200 o pay) (okPart1240 o pay)) (Book.pair 1320 (okPart1280 o pay) (Book.pair 1360 (okPart1320 o pay) (okPart1360 o pay)))) (Book.pair 1480 (Book.pair 1440 (okPart1400 o pay) (okPart1440 o pay)) (Book.pair 1520 (okPart1480 o pay) (Book.pair 1560 (okPart1520 o pay) (okPart1560 o pay))))))

end MelissenBridge.Graphs.C8
