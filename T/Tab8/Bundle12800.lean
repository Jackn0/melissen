import T.Tab8.Page12800
import T.Tab8.Page12840
import T.Tab8.Page12880
import T.Tab8.Page12920
import T.Tab8.Page12960
import T.Tab8.Page13000
import T.Tab8.Page13040
import T.Tab8.Page13080
import T.Tab8.Page13120
import T.Tab8.Page13160
import T.Tab8.Page13200
import T.Tab8.Page13240
import T.Tab8.Page13280
import T.Tab8.Page13320
import T.Tab8.Page13360
import T.Tab8.Page13400
import T.Tab8.Page13440
import T.Tab8.Page13480
import T.Tab8.Page13520
import T.Tab8.Page13560

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub12800 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub12800.done (Solved 8 T B) :=
  (Book.pair 13200 (Book.pair 13000 (Book.pair 12880 (Book.pair 12840 (okPart12800 o pay) (okPart12840 o pay)) (Book.pair 12920 (okPart12880 o pay) (Book.pair 12960 (okPart12920 o pay) (okPart12960 o pay)))) (Book.pair 13080 (Book.pair 13040 (okPart13000 o pay) (okPart13040 o pay)) (Book.pair 13120 (okPart13080 o pay) (Book.pair 13160 (okPart13120 o pay) (okPart13160 o pay))))) (Book.pair 13400 (Book.pair 13280 (Book.pair 13240 (okPart13200 o pay) (okPart13240 o pay)) (Book.pair 13320 (okPart13280 o pay) (Book.pair 13360 (okPart13320 o pay) (okPart13360 o pay)))) (Book.pair 13480 (Book.pair 13440 (okPart13400 o pay) (okPart13440 o pay)) (Book.pair 13520 (okPart13480 o pay) (Book.pair 13560 (okPart13520 o pay) (okPart13560 o pay))))))

end MelissenBridge.Graphs.C8
