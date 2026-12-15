import T.Tab8.Page19200
import T.Tab8.Page19240
import T.Tab8.Page19280
import T.Tab8.Page19320
import T.Tab8.Page19360
import T.Tab8.Page19400
import T.Tab8.Page19440
import T.Tab8.Page19480
import T.Tab8.Page19520
import T.Tab8.Page19560
import T.Tab8.Page19600
import T.Tab8.Page19640
import T.Tab8.Page19680
import T.Tab8.Page19720
import T.Tab8.Page19760
import T.Tab8.Page19800
import T.Tab8.Page19840
import T.Tab8.Page19880
import T.Tab8.Page19920
import T.Tab8.Page19960

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub19200 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub19200.done (Solved 8 T B) :=
  (Book.pair 19600 (Book.pair 19400 (Book.pair 19280 (Book.pair 19240 (okPart19200 o pay) (okPart19240 o pay)) (Book.pair 19320 (okPart19280 o pay) (Book.pair 19360 (okPart19320 o pay) (okPart19360 o pay)))) (Book.pair 19480 (Book.pair 19440 (okPart19400 o pay) (okPart19440 o pay)) (Book.pair 19520 (okPart19480 o pay) (Book.pair 19560 (okPart19520 o pay) (okPart19560 o pay))))) (Book.pair 19800 (Book.pair 19680 (Book.pair 19640 (okPart19600 o pay) (okPart19640 o pay)) (Book.pair 19720 (okPart19680 o pay) (Book.pair 19760 (okPart19720 o pay) (okPart19760 o pay)))) (Book.pair 19880 (Book.pair 19840 (okPart19800 o pay) (okPart19840 o pay)) (Book.pair 19920 (okPart19880 o pay) (Book.pair 19960 (okPart19920 o pay) (okPart19960 o pay))))))

end MelissenBridge.Graphs.C8
