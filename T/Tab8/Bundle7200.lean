import T.Tab8.Page7200
import T.Tab8.Page7240
import T.Tab8.Page7280
import T.Tab8.Page7320
import T.Tab8.Page7360
import T.Tab8.Page7400
import T.Tab8.Page7440
import T.Tab8.Page7480
import T.Tab8.Page7520
import T.Tab8.Page7560
import T.Tab8.Page7600
import T.Tab8.Page7640
import T.Tab8.Page7680
import T.Tab8.Page7720
import T.Tab8.Page7760
import T.Tab8.Page7800
import T.Tab8.Page7840
import T.Tab8.Page7880
import T.Tab8.Page7920
import T.Tab8.Page7960

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub7200 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub7200.done (Solved 8 T B) :=
  (Book.pair 7600 (Book.pair 7400 (Book.pair 7280 (Book.pair 7240 (okPart7200 o pay) (okPart7240 o pay)) (Book.pair 7320 (okPart7280 o pay) (Book.pair 7360 (okPart7320 o pay) (okPart7360 o pay)))) (Book.pair 7480 (Book.pair 7440 (okPart7400 o pay) (okPart7440 o pay)) (Book.pair 7520 (okPart7480 o pay) (Book.pair 7560 (okPart7520 o pay) (okPart7560 o pay))))) (Book.pair 7800 (Book.pair 7680 (Book.pair 7640 (okPart7600 o pay) (okPart7640 o pay)) (Book.pair 7720 (okPart7680 o pay) (Book.pair 7760 (okPart7720 o pay) (okPart7760 o pay)))) (Book.pair 7880 (Book.pair 7840 (okPart7800 o pay) (okPart7840 o pay)) (Book.pair 7920 (okPart7880 o pay) (Book.pair 7960 (okPart7920 o pay) (okPart7960 o pay))))))

end MelissenBridge.Graphs.C8
