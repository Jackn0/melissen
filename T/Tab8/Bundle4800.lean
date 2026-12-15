import T.Tab8.Page4800
import T.Tab8.Page4840
import T.Tab8.Page4880
import T.Tab8.Page4920
import T.Tab8.Page4960
import T.Tab8.Page5000
import T.Tab8.Page5040
import T.Tab8.Page5080
import T.Tab8.Page5120
import T.Tab8.Page5160
import T.Tab8.Page5200
import T.Tab8.Page5240
import T.Tab8.Page5280
import T.Tab8.Page5320
import T.Tab8.Page5360
import T.Tab8.Page5400
import T.Tab8.Page5440
import T.Tab8.Page5480
import T.Tab8.Page5520
import T.Tab8.Page5560

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub4800 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub4800.done (Solved 8 T B) :=
  (Book.pair 5200 (Book.pair 5000 (Book.pair 4880 (Book.pair 4840 (okPart4800 o pay) (okPart4840 o pay)) (Book.pair 4920 (okPart4880 o pay) (Book.pair 4960 (okPart4920 o pay) (okPart4960 o pay)))) (Book.pair 5080 (Book.pair 5040 (okPart5000 o pay) (okPart5040 o pay)) (Book.pair 5120 (okPart5080 o pay) (Book.pair 5160 (okPart5120 o pay) (okPart5160 o pay))))) (Book.pair 5400 (Book.pair 5280 (Book.pair 5240 (okPart5200 o pay) (okPart5240 o pay)) (Book.pair 5320 (okPart5280 o pay) (Book.pair 5360 (okPart5320 o pay) (okPart5360 o pay)))) (Book.pair 5480 (Book.pair 5440 (okPart5400 o pay) (okPart5440 o pay)) (Book.pair 5520 (okPart5480 o pay) (Book.pair 5560 (okPart5520 o pay) (okPart5560 o pay))))))

end MelissenBridge.Graphs.C8
