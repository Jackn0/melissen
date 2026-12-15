import T.Tab8.Page20800
import T.Tab8.Page20840
import T.Tab8.Page20880
import T.Tab8.Page20920
import T.Tab8.Page20960
import T.Tab8.Page21000
import T.Tab8.Page21040
import T.Tab8.Page21080
import T.Tab8.Page21120
import T.Tab8.Page21160
import T.Tab8.Page21200
import T.Tab8.Page21240
import T.Tab8.Page21280
import T.Tab8.Page21320
import T.Tab8.Page21360
import T.Tab8.Page21400
import T.Tab8.Page21440
import T.Tab8.Page21480
import T.Tab8.Page21520
import T.Tab8.Page21560

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub20800 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub20800.done (Solved 8 T B) :=
  (Book.pair 21200 (Book.pair 21000 (Book.pair 20880 (Book.pair 20840 (okPart20800 o pay) (okPart20840 o pay)) (Book.pair 20920 (okPart20880 o pay) (Book.pair 20960 (okPart20920 o pay) (okPart20960 o pay)))) (Book.pair 21080 (Book.pair 21040 (okPart21000 o pay) (okPart21040 o pay)) (Book.pair 21120 (okPart21080 o pay) (Book.pair 21160 (okPart21120 o pay) (okPart21160 o pay))))) (Book.pair 21400 (Book.pair 21280 (Book.pair 21240 (okPart21200 o pay) (okPart21240 o pay)) (Book.pair 21320 (okPart21280 o pay) (Book.pair 21360 (okPart21320 o pay) (okPart21360 o pay)))) (Book.pair 21480 (Book.pair 21440 (okPart21400 o pay) (okPart21440 o pay)) (Book.pair 21520 (okPart21480 o pay) (Book.pair 21560 (okPart21520 o pay) (okPart21560 o pay))))))

end MelissenBridge.Graphs.C8
