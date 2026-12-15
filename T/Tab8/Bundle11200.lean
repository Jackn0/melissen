import T.Tab8.Page11200
import T.Tab8.Page11240
import T.Tab8.Page11280
import T.Tab8.Page11320
import T.Tab8.Page11360
import T.Tab8.Page11400
import T.Tab8.Page11440
import T.Tab8.Page11480
import T.Tab8.Page11520
import T.Tab8.Page11560
import T.Tab8.Page11600
import T.Tab8.Page11640
import T.Tab8.Page11680
import T.Tab8.Page11720
import T.Tab8.Page11760
import T.Tab8.Page11800
import T.Tab8.Page11840
import T.Tab8.Page11880
import T.Tab8.Page11920
import T.Tab8.Page11960

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub11200 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub11200.done (Solved 8 T B) :=
  (Book.pair 11600 (Book.pair 11400 (Book.pair 11280 (Book.pair 11240 (okPart11200 o pay) (okPart11240 o pay)) (Book.pair 11320 (okPart11280 o pay) (Book.pair 11360 (okPart11320 o pay) (okPart11360 o pay)))) (Book.pair 11480 (Book.pair 11440 (okPart11400 o pay) (okPart11440 o pay)) (Book.pair 11520 (okPart11480 o pay) (Book.pair 11560 (okPart11520 o pay) (okPart11560 o pay))))) (Book.pair 11800 (Book.pair 11680 (Book.pair 11640 (okPart11600 o pay) (okPart11640 o pay)) (Book.pair 11720 (okPart11680 o pay) (Book.pair 11760 (okPart11720 o pay) (okPart11760 o pay)))) (Book.pair 11880 (Book.pair 11840 (okPart11800 o pay) (okPart11840 o pay)) (Book.pair 11920 (okPart11880 o pay) (Book.pair 11960 (okPart11920 o pay) (okPart11960 o pay))))))

end MelissenBridge.Graphs.C8
