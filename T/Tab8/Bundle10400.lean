import T.Tab8.Page10400
import T.Tab8.Page10440
import T.Tab8.Page10480
import T.Tab8.Page10520
import T.Tab8.Page10560
import T.Tab8.Page10600
import T.Tab8.Page10640
import T.Tab8.Page10680
import T.Tab8.Page10720
import T.Tab8.Page10760
import T.Tab8.Page10800
import T.Tab8.Page10840
import T.Tab8.Page10880
import T.Tab8.Page10920
import T.Tab8.Page10960
import T.Tab8.Page11000
import T.Tab8.Page11040
import T.Tab8.Page11080
import T.Tab8.Page11120
import T.Tab8.Page11160

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub10400 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub10400.done (Solved 8 T B) :=
  (Book.pair 10800 (Book.pair 10600 (Book.pair 10480 (Book.pair 10440 (okPart10400 o pay) (okPart10440 o pay)) (Book.pair 10520 (okPart10480 o pay) (Book.pair 10560 (okPart10520 o pay) (okPart10560 o pay)))) (Book.pair 10680 (Book.pair 10640 (okPart10600 o pay) (okPart10640 o pay)) (Book.pair 10720 (okPart10680 o pay) (Book.pair 10760 (okPart10720 o pay) (okPart10760 o pay))))) (Book.pair 11000 (Book.pair 10880 (Book.pair 10840 (okPart10800 o pay) (okPart10840 o pay)) (Book.pair 10920 (okPart10880 o pay) (Book.pair 10960 (okPart10920 o pay) (okPart10960 o pay)))) (Book.pair 11080 (Book.pair 11040 (okPart11000 o pay) (okPart11040 o pay)) (Book.pair 11120 (okPart11080 o pay) (Book.pair 11160 (okPart11120 o pay) (okPart11160 o pay))))))

end MelissenBridge.Graphs.C8
