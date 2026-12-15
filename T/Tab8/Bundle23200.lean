import T.Tab8.Page23200
import T.Tab8.Page23240
import T.Tab8.Page23280
import T.Tab8.Page23320
import T.Tab8.Page23360
import T.Tab8.Page23400
import T.Tab8.Page23440
import T.Tab8.Page23480
import T.Tab8.Page23520
import T.Tab8.Page23560
import T.Tab8.Page23600
import T.Tab8.Page23640
import T.Tab8.Page23680
import T.Tab8.Page23720
import T.Tab8.Page23760
import T.Tab8.Page23800
import T.Tab8.Page23840
import T.Tab8.Page23880
import T.Tab8.Page23920
import T.Tab8.Page23960

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub23200 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub23200.done (Solved 8 T B) :=
  (Book.pair 23600 (Book.pair 23400 (Book.pair 23280 (Book.pair 23240 (okPart23200 o pay) (okPart23240 o pay)) (Book.pair 23320 (okPart23280 o pay) (Book.pair 23360 (okPart23320 o pay) (okPart23360 o pay)))) (Book.pair 23480 (Book.pair 23440 (okPart23400 o pay) (okPart23440 o pay)) (Book.pair 23520 (okPart23480 o pay) (Book.pair 23560 (okPart23520 o pay) (okPart23560 o pay))))) (Book.pair 23800 (Book.pair 23680 (Book.pair 23640 (okPart23600 o pay) (okPart23640 o pay)) (Book.pair 23720 (okPart23680 o pay) (Book.pair 23760 (okPart23720 o pay) (okPart23760 o pay)))) (Book.pair 23880 (Book.pair 23840 (okPart23800 o pay) (okPart23840 o pay)) (Book.pair 23920 (okPart23880 o pay) (Book.pair 23960 (okPart23920 o pay) (okPart23960 o pay))))))

end MelissenBridge.Graphs.C8
