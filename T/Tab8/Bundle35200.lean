import T.Tab8.Page35200
import T.Tab8.Page35240
import T.Tab8.Page35280
import T.Tab8.Page35320
import T.Tab8.Page35360
import T.Tab8.Page35400
import T.Tab8.Page35440
import T.Tab8.Page35480
import T.Tab8.Page35520
import T.Tab8.Page35560
import T.Tab8.Page35600
import T.Tab8.Page35640
import T.Tab8.Page35680
import T.Tab8.Page35720
import T.Tab8.Page35760
import T.Tab8.Page35800
import T.Tab8.Page35840
import T.Tab8.Page35880
import T.Tab8.Page35920
import T.Tab8.Page35960

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub35200 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub35200.done (Solved 8 T B) :=
  (Book.pair 35600 (Book.pair 35400 (Book.pair 35280 (Book.pair 35240 (okPart35200 o pay) (okPart35240 o pay)) (Book.pair 35320 (okPart35280 o pay) (Book.pair 35360 (okPart35320 o pay) (okPart35360 o pay)))) (Book.pair 35480 (Book.pair 35440 (okPart35400 o pay) (okPart35440 o pay)) (Book.pair 35520 (okPart35480 o pay) (Book.pair 35560 (okPart35520 o pay) (okPart35560 o pay))))) (Book.pair 35800 (Book.pair 35680 (Book.pair 35640 (okPart35600 o pay) (okPart35640 o pay)) (Book.pair 35720 (okPart35680 o pay) (Book.pair 35760 (okPart35720 o pay) (okPart35760 o pay)))) (Book.pair 35880 (Book.pair 35840 (okPart35800 o pay) (okPart35840 o pay)) (Book.pair 35920 (okPart35880 o pay) (Book.pair 35960 (okPart35920 o pay) (okPart35960 o pay))))))

end MelissenBridge.Graphs.C8
