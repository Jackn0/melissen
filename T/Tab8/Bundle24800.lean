import T.Tab8.Page24800
import T.Tab8.Page24840
import T.Tab8.Page24880
import T.Tab8.Page24920
import T.Tab8.Page24960
import T.Tab8.Page25000
import T.Tab8.Page25040
import T.Tab8.Page25080
import T.Tab8.Page25120
import T.Tab8.Page25160
import T.Tab8.Page25200
import T.Tab8.Page25240
import T.Tab8.Page25280
import T.Tab8.Page25320
import T.Tab8.Page25360
import T.Tab8.Page25400
import T.Tab8.Page25440
import T.Tab8.Page25480
import T.Tab8.Page25520
import T.Tab8.Page25560

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub24800 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub24800.done (Solved 8 T B) :=
  (Book.pair 25200 (Book.pair 25000 (Book.pair 24880 (Book.pair 24840 (okPart24800 o pay) (okPart24840 o pay)) (Book.pair 24920 (okPart24880 o pay) (Book.pair 24960 (okPart24920 o pay) (okPart24960 o pay)))) (Book.pair 25080 (Book.pair 25040 (okPart25000 o pay) (okPart25040 o pay)) (Book.pair 25120 (okPart25080 o pay) (Book.pair 25160 (okPart25120 o pay) (okPart25160 o pay))))) (Book.pair 25400 (Book.pair 25280 (Book.pair 25240 (okPart25200 o pay) (okPart25240 o pay)) (Book.pair 25320 (okPart25280 o pay) (Book.pair 25360 (okPart25320 o pay) (okPart25360 o pay)))) (Book.pair 25480 (Book.pair 25440 (okPart25400 o pay) (okPart25440 o pay)) (Book.pair 25520 (okPart25480 o pay) (Book.pair 25560 (okPart25520 o pay) (okPart25560 o pay))))))

end MelissenBridge.Graphs.C8
