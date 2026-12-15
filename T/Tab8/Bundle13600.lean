import T.Tab8.Page13600
import T.Tab8.Page13640
import T.Tab8.Page13680
import T.Tab8.Page13720
import T.Tab8.Page13760
import T.Tab8.Page13800
import T.Tab8.Page13840
import T.Tab8.Page13880
import T.Tab8.Page13920
import T.Tab8.Page13960
import T.Tab8.Page14000
import T.Tab8.Page14040
import T.Tab8.Page14080
import T.Tab8.Page14120
import T.Tab8.Page14160
import T.Tab8.Page14200
import T.Tab8.Page14240
import T.Tab8.Page14280
import T.Tab8.Page14320
import T.Tab8.Page14360

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub13600 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub13600.done (Solved 8 T B) :=
  (Book.pair 14000 (Book.pair 13800 (Book.pair 13680 (Book.pair 13640 (okPart13600 o pay) (okPart13640 o pay)) (Book.pair 13720 (okPart13680 o pay) (Book.pair 13760 (okPart13720 o pay) (okPart13760 o pay)))) (Book.pair 13880 (Book.pair 13840 (okPart13800 o pay) (okPart13840 o pay)) (Book.pair 13920 (okPart13880 o pay) (Book.pair 13960 (okPart13920 o pay) (okPart13960 o pay))))) (Book.pair 14200 (Book.pair 14080 (Book.pair 14040 (okPart14000 o pay) (okPart14040 o pay)) (Book.pair 14120 (okPart14080 o pay) (Book.pair 14160 (okPart14120 o pay) (okPart14160 o pay)))) (Book.pair 14280 (Book.pair 14240 (okPart14200 o pay) (okPart14240 o pay)) (Book.pair 14320 (okPart14280 o pay) (Book.pair 14360 (okPart14320 o pay) (okPart14360 o pay))))))

end MelissenBridge.Graphs.C8
