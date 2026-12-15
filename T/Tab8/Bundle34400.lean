import T.Tab8.Page34400
import T.Tab8.Page34440
import T.Tab8.Page34480
import T.Tab8.Page34520
import T.Tab8.Page34560
import T.Tab8.Page34600
import T.Tab8.Page34640
import T.Tab8.Page34680
import T.Tab8.Page34720
import T.Tab8.Page34760
import T.Tab8.Page34800
import T.Tab8.Page34840
import T.Tab8.Page34880
import T.Tab8.Page34920
import T.Tab8.Page34960
import T.Tab8.Page35000
import T.Tab8.Page35040
import T.Tab8.Page35080
import T.Tab8.Page35120
import T.Tab8.Page35160

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub34400 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub34400.done (Solved 8 T B) :=
  (Book.pair 34800 (Book.pair 34600 (Book.pair 34480 (Book.pair 34440 (okPart34400 o pay) (okPart34440 o pay)) (Book.pair 34520 (okPart34480 o pay) (Book.pair 34560 (okPart34520 o pay) (okPart34560 o pay)))) (Book.pair 34680 (Book.pair 34640 (okPart34600 o pay) (okPart34640 o pay)) (Book.pair 34720 (okPart34680 o pay) (Book.pair 34760 (okPart34720 o pay) (okPart34760 o pay))))) (Book.pair 35000 (Book.pair 34880 (Book.pair 34840 (okPart34800 o pay) (okPart34840 o pay)) (Book.pair 34920 (okPart34880 o pay) (Book.pair 34960 (okPart34920 o pay) (okPart34960 o pay)))) (Book.pair 35080 (Book.pair 35040 (okPart35000 o pay) (okPart35040 o pay)) (Book.pair 35120 (okPart35080 o pay) (Book.pair 35160 (okPart35120 o pay) (okPart35160 o pay))))))

end MelissenBridge.Graphs.C8
