import T.Tab8.Page0
import T.Tab8.Page40
import T.Tab8.Page80
import T.Tab8.Page120
import T.Tab8.Page160
import T.Tab8.Page200
import T.Tab8.Page240
import T.Tab8.Page280
import T.Tab8.Page320
import T.Tab8.Page360
import T.Tab8.Page400
import T.Tab8.Page440
import T.Tab8.Page480
import T.Tab8.Page520
import T.Tab8.Page560
import T.Tab8.Page600
import T.Tab8.Page640
import T.Tab8.Page680
import T.Tab8.Page720
import T.Tab8.Page760

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub0 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub0.done (Solved 8 T B) :=
  (Book.pair 400 (Book.pair 200 (Book.pair 80 (Book.pair 40 (okPart0 o pay) (okPart40 o pay)) (Book.pair 120 (okPart80 o pay) (Book.pair 160 (okPart120 o pay) (okPart160 o pay)))) (Book.pair 280 (Book.pair 240 (okPart200 o pay) (okPart240 o pay)) (Book.pair 320 (okPart280 o pay) (Book.pair 360 (okPart320 o pay) (okPart360 o pay))))) (Book.pair 600 (Book.pair 480 (Book.pair 440 (okPart400 o pay) (okPart440 o pay)) (Book.pair 520 (okPart480 o pay) (Book.pair 560 (okPart520 o pay) (okPart560 o pay)))) (Book.pair 680 (Book.pair 640 (okPart600 o pay) (okPart640 o pay)) (Book.pair 720 (okPart680 o pay) (Book.pair 760 (okPart720 o pay) (okPart760 o pay))))))

end MelissenBridge.Graphs.C8
