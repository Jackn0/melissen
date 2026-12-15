import T.Tab8.Page28000
import T.Tab8.Page28040
import T.Tab8.Page28080
import T.Tab8.Page28120
import T.Tab8.Page28160
import T.Tab8.Page28200
import T.Tab8.Page28240
import T.Tab8.Page28280
import T.Tab8.Page28320
import T.Tab8.Page28360
import T.Tab8.Page28400
import T.Tab8.Page28440
import T.Tab8.Page28480
import T.Tab8.Page28520
import T.Tab8.Page28560
import T.Tab8.Page28600
import T.Tab8.Page28640
import T.Tab8.Page28680
import T.Tab8.Page28720
import T.Tab8.Page28760

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub28000 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub28000.done (Solved 8 T B) :=
  (Book.pair 28400 (Book.pair 28200 (Book.pair 28080 (Book.pair 28040 (okPart28000 o pay) (okPart28040 o pay)) (Book.pair 28120 (okPart28080 o pay) (Book.pair 28160 (okPart28120 o pay) (okPart28160 o pay)))) (Book.pair 28280 (Book.pair 28240 (okPart28200 o pay) (okPart28240 o pay)) (Book.pair 28320 (okPart28280 o pay) (Book.pair 28360 (okPart28320 o pay) (okPart28360 o pay))))) (Book.pair 28600 (Book.pair 28480 (Book.pair 28440 (okPart28400 o pay) (okPart28440 o pay)) (Book.pair 28520 (okPart28480 o pay) (Book.pair 28560 (okPart28520 o pay) (okPart28560 o pay)))) (Book.pair 28680 (Book.pair 28640 (okPart28600 o pay) (okPart28640 o pay)) (Book.pair 28720 (okPart28680 o pay) (Book.pair 28760 (okPart28720 o pay) (okPart28760 o pay))))))

end MelissenBridge.Graphs.C8
