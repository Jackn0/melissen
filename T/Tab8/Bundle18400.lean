import T.Tab8.Page18400
import T.Tab8.Page18440
import T.Tab8.Page18480
import T.Tab8.Page18520
import T.Tab8.Page18560
import T.Tab8.Page18600
import T.Tab8.Page18640
import T.Tab8.Page18680
import T.Tab8.Page18720
import T.Tab8.Page18760
import T.Tab8.Page18800
import T.Tab8.Page18840
import T.Tab8.Page18880
import T.Tab8.Page18920
import T.Tab8.Page18960
import T.Tab8.Page19000
import T.Tab8.Page19040
import T.Tab8.Page19080
import T.Tab8.Page19120
import T.Tab8.Page19160

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub18400 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub18400.done (Solved 8 T B) :=
  (Book.pair 18800 (Book.pair 18600 (Book.pair 18480 (Book.pair 18440 (okPart18400 o pay) (okPart18440 o pay)) (Book.pair 18520 (okPart18480 o pay) (Book.pair 18560 (okPart18520 o pay) (okPart18560 o pay)))) (Book.pair 18680 (Book.pair 18640 (okPart18600 o pay) (okPart18640 o pay)) (Book.pair 18720 (okPart18680 o pay) (Book.pair 18760 (okPart18720 o pay) (okPart18760 o pay))))) (Book.pair 19000 (Book.pair 18880 (Book.pair 18840 (okPart18800 o pay) (okPart18840 o pay)) (Book.pair 18920 (okPart18880 o pay) (Book.pair 18960 (okPart18920 o pay) (okPart18960 o pay)))) (Book.pair 19080 (Book.pair 19040 (okPart19000 o pay) (okPart19040 o pay)) (Book.pair 19120 (okPart19080 o pay) (Book.pair 19160 (okPart19120 o pay) (okPart19160 o pay))))))

end MelissenBridge.Graphs.C8
