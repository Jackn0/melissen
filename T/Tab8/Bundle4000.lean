import T.Tab8.Page4000
import T.Tab8.Page4040
import T.Tab8.Page4080
import T.Tab8.Page4120
import T.Tab8.Page4160
import T.Tab8.Page4200
import T.Tab8.Page4240
import T.Tab8.Page4280
import T.Tab8.Page4320
import T.Tab8.Page4360
import T.Tab8.Page4400
import T.Tab8.Page4440
import T.Tab8.Page4480
import T.Tab8.Page4520
import T.Tab8.Page4560
import T.Tab8.Page4600
import T.Tab8.Page4640
import T.Tab8.Page4680
import T.Tab8.Page4720
import T.Tab8.Page4760

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub4000 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub4000.done (Solved 8 T B) :=
  (Book.pair 4400 (Book.pair 4200 (Book.pair 4080 (Book.pair 4040 (okPart4000 o pay) (okPart4040 o pay)) (Book.pair 4120 (okPart4080 o pay) (Book.pair 4160 (okPart4120 o pay) (okPart4160 o pay)))) (Book.pair 4280 (Book.pair 4240 (okPart4200 o pay) (okPart4240 o pay)) (Book.pair 4320 (okPart4280 o pay) (Book.pair 4360 (okPart4320 o pay) (okPart4360 o pay))))) (Book.pair 4600 (Book.pair 4480 (Book.pair 4440 (okPart4400 o pay) (okPart4440 o pay)) (Book.pair 4520 (okPart4480 o pay) (Book.pair 4560 (okPart4520 o pay) (okPart4560 o pay)))) (Book.pair 4680 (Book.pair 4640 (okPart4600 o pay) (okPart4640 o pay)) (Book.pair 4720 (okPart4680 o pay) (Book.pair 4760 (okPart4720 o pay) (okPart4760 o pay))))))

end MelissenBridge.Graphs.C8
