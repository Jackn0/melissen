import T.Tab8.Page8800
import T.Tab8.Page8840
import T.Tab8.Page8880
import T.Tab8.Page8920
import T.Tab8.Page8960
import T.Tab8.Page9000
import T.Tab8.Page9040
import T.Tab8.Page9080
import T.Tab8.Page9120
import T.Tab8.Page9160
import T.Tab8.Page9200
import T.Tab8.Page9240
import T.Tab8.Page9280
import T.Tab8.Page9320
import T.Tab8.Page9360
import T.Tab8.Page9400
import T.Tab8.Page9440
import T.Tab8.Page9480
import T.Tab8.Page9520
import T.Tab8.Page9560

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub8800 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub8800.done (Solved 8 T B) :=
  (Book.pair 9200 (Book.pair 9000 (Book.pair 8880 (Book.pair 8840 (okPart8800 o pay) (okPart8840 o pay)) (Book.pair 8920 (okPart8880 o pay) (Book.pair 8960 (okPart8920 o pay) (okPart8960 o pay)))) (Book.pair 9080 (Book.pair 9040 (okPart9000 o pay) (okPart9040 o pay)) (Book.pair 9120 (okPart9080 o pay) (Book.pair 9160 (okPart9120 o pay) (okPart9160 o pay))))) (Book.pair 9400 (Book.pair 9280 (Book.pair 9240 (okPart9200 o pay) (okPart9240 o pay)) (Book.pair 9320 (okPart9280 o pay) (Book.pair 9360 (okPart9320 o pay) (okPart9360 o pay)))) (Book.pair 9480 (Book.pair 9440 (okPart9400 o pay) (okPart9440 o pay)) (Book.pair 9520 (okPart9480 o pay) (Book.pair 9560 (okPart9520 o pay) (okPart9560 o pay))))))

end MelissenBridge.Graphs.C8
