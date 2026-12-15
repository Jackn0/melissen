import T.Tab8.Page24000
import T.Tab8.Page24040
import T.Tab8.Page24080
import T.Tab8.Page24120
import T.Tab8.Page24160
import T.Tab8.Page24200
import T.Tab8.Page24240
import T.Tab8.Page24280
import T.Tab8.Page24320
import T.Tab8.Page24360
import T.Tab8.Page24400
import T.Tab8.Page24440
import T.Tab8.Page24480
import T.Tab8.Page24520
import T.Tab8.Page24560
import T.Tab8.Page24600
import T.Tab8.Page24640
import T.Tab8.Page24680
import T.Tab8.Page24720
import T.Tab8.Page24760

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub24000 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub24000.done (Solved 8 T B) :=
  (Book.pair 24400 (Book.pair 24200 (Book.pair 24080 (Book.pair 24040 (okPart24000 o pay) (okPart24040 o pay)) (Book.pair 24120 (okPart24080 o pay) (Book.pair 24160 (okPart24120 o pay) (okPart24160 o pay)))) (Book.pair 24280 (Book.pair 24240 (okPart24200 o pay) (okPart24240 o pay)) (Book.pair 24320 (okPart24280 o pay) (Book.pair 24360 (okPart24320 o pay) (okPart24360 o pay))))) (Book.pair 24600 (Book.pair 24480 (Book.pair 24440 (okPart24400 o pay) (okPart24440 o pay)) (Book.pair 24520 (okPart24480 o pay) (Book.pair 24560 (okPart24520 o pay) (okPart24560 o pay)))) (Book.pair 24680 (Book.pair 24640 (okPart24600 o pay) (okPart24640 o pay)) (Book.pair 24720 (okPart24680 o pay) (Book.pair 24760 (okPart24720 o pay) (okPart24760 o pay))))))

end MelissenBridge.Graphs.C8
