import T.Tab8.Page6400
import T.Tab8.Page6440
import T.Tab8.Page6480
import T.Tab8.Page6520
import T.Tab8.Page6560
import T.Tab8.Page6600
import T.Tab8.Page6640
import T.Tab8.Page6680
import T.Tab8.Page6720
import T.Tab8.Page6760
import T.Tab8.Page6800
import T.Tab8.Page6840
import T.Tab8.Page6880
import T.Tab8.Page6920
import T.Tab8.Page6960
import T.Tab8.Page7000
import T.Tab8.Page7040
import T.Tab8.Page7080
import T.Tab8.Page7120
import T.Tab8.Page7160

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub6400 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub6400.done (Solved 8 T B) :=
  (Book.pair 6800 (Book.pair 6600 (Book.pair 6480 (Book.pair 6440 (okPart6400 o pay) (okPart6440 o pay)) (Book.pair 6520 (okPart6480 o pay) (Book.pair 6560 (okPart6520 o pay) (okPart6560 o pay)))) (Book.pair 6680 (Book.pair 6640 (okPart6600 o pay) (okPart6640 o pay)) (Book.pair 6720 (okPart6680 o pay) (Book.pair 6760 (okPart6720 o pay) (okPart6760 o pay))))) (Book.pair 7000 (Book.pair 6880 (Book.pair 6840 (okPart6800 o pay) (okPart6840 o pay)) (Book.pair 6920 (okPart6880 o pay) (Book.pair 6960 (okPart6920 o pay) (okPart6960 o pay)))) (Book.pair 7080 (Book.pair 7040 (okPart7000 o pay) (okPart7040 o pay)) (Book.pair 7120 (okPart7080 o pay) (Book.pair 7160 (okPart7120 o pay) (okPart7160 o pay))))))

end MelissenBridge.Graphs.C8
