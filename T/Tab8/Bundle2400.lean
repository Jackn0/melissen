import T.Tab8.Page2400
import T.Tab8.Page2440
import T.Tab8.Page2480
import T.Tab8.Page2520
import T.Tab8.Page2560
import T.Tab8.Page2600
import T.Tab8.Page2640
import T.Tab8.Page2680
import T.Tab8.Page2720
import T.Tab8.Page2760
import T.Tab8.Page2800
import T.Tab8.Page2840
import T.Tab8.Page2880
import T.Tab8.Page2920
import T.Tab8.Page2960
import T.Tab8.Page3000
import T.Tab8.Page3040
import T.Tab8.Page3080
import T.Tab8.Page3120
import T.Tab8.Page3160

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub2400 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub2400.done (Solved 8 T B) :=
  (Book.pair 2800 (Book.pair 2600 (Book.pair 2480 (Book.pair 2440 (okPart2400 o pay) (okPart2440 o pay)) (Book.pair 2520 (okPart2480 o pay) (Book.pair 2560 (okPart2520 o pay) (okPart2560 o pay)))) (Book.pair 2680 (Book.pair 2640 (okPart2600 o pay) (okPart2640 o pay)) (Book.pair 2720 (okPart2680 o pay) (Book.pair 2760 (okPart2720 o pay) (okPart2760 o pay))))) (Book.pair 3000 (Book.pair 2880 (Book.pair 2840 (okPart2800 o pay) (okPart2840 o pay)) (Book.pair 2920 (okPart2880 o pay) (Book.pair 2960 (okPart2920 o pay) (okPart2960 o pay)))) (Book.pair 3080 (Book.pair 3040 (okPart3000 o pay) (okPart3040 o pay)) (Book.pair 3120 (okPart3080 o pay) (Book.pair 3160 (okPart3120 o pay) (okPart3160 o pay))))))

end MelissenBridge.Graphs.C8
