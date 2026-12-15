import T.Tab8.Page31200
import T.Tab8.Page31240
import T.Tab8.Page31280
import T.Tab8.Page31320
import T.Tab8.Page31360
import T.Tab8.Page31400
import T.Tab8.Page31440
import T.Tab8.Page31480
import T.Tab8.Page31520
import T.Tab8.Page31560
import T.Tab8.Page31600
import T.Tab8.Page31640
import T.Tab8.Page31680
import T.Tab8.Page31720
import T.Tab8.Page31760
import T.Tab8.Page31800
import T.Tab8.Page31840
import T.Tab8.Page31880
import T.Tab8.Page31920
import T.Tab8.Page31960

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub31200 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub31200.done (Solved 8 T B) :=
  (Book.pair 31600 (Book.pair 31400 (Book.pair 31280 (Book.pair 31240 (okPart31200 o pay) (okPart31240 o pay)) (Book.pair 31320 (okPart31280 o pay) (Book.pair 31360 (okPart31320 o pay) (okPart31360 o pay)))) (Book.pair 31480 (Book.pair 31440 (okPart31400 o pay) (okPart31440 o pay)) (Book.pair 31520 (okPart31480 o pay) (Book.pair 31560 (okPart31520 o pay) (okPart31560 o pay))))) (Book.pair 31800 (Book.pair 31680 (Book.pair 31640 (okPart31600 o pay) (okPart31640 o pay)) (Book.pair 31720 (okPart31680 o pay) (Book.pair 31760 (okPart31720 o pay) (okPart31760 o pay)))) (Book.pair 31880 (Book.pair 31840 (okPart31800 o pay) (okPart31840 o pay)) (Book.pair 31920 (okPart31880 o pay) (Book.pair 31960 (okPart31920 o pay) (okPart31960 o pay))))))

end MelissenBridge.Graphs.C8
