import T.Tab8.Page5600
import T.Tab8.Page5640
import T.Tab8.Page5680
import T.Tab8.Page5720
import T.Tab8.Page5760
import T.Tab8.Page5800
import T.Tab8.Page5840
import T.Tab8.Page5880
import T.Tab8.Page5920
import T.Tab8.Page5960
import T.Tab8.Page6000
import T.Tab8.Page6040
import T.Tab8.Page6080
import T.Tab8.Page6120
import T.Tab8.Page6160
import T.Tab8.Page6200
import T.Tab8.Page6240
import T.Tab8.Page6280
import T.Tab8.Page6320
import T.Tab8.Page6360

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub5600 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub5600.done (Solved 8 T B) :=
  (Book.pair 6000 (Book.pair 5800 (Book.pair 5680 (Book.pair 5640 (okPart5600 o pay) (okPart5640 o pay)) (Book.pair 5720 (okPart5680 o pay) (Book.pair 5760 (okPart5720 o pay) (okPart5760 o pay)))) (Book.pair 5880 (Book.pair 5840 (okPart5800 o pay) (okPart5840 o pay)) (Book.pair 5920 (okPart5880 o pay) (Book.pair 5960 (okPart5920 o pay) (okPart5960 o pay))))) (Book.pair 6200 (Book.pair 6080 (Book.pair 6040 (okPart6000 o pay) (okPart6040 o pay)) (Book.pair 6120 (okPart6080 o pay) (Book.pair 6160 (okPart6120 o pay) (okPart6160 o pay)))) (Book.pair 6280 (Book.pair 6240 (okPart6200 o pay) (okPart6240 o pay)) (Book.pair 6320 (okPart6280 o pay) (Book.pair 6360 (okPart6320 o pay) (okPart6360 o pay))))))

end MelissenBridge.Graphs.C8
