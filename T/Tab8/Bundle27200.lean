import T.Tab8.Page27200
import T.Tab8.Page27240
import T.Tab8.Page27280
import T.Tab8.Page27320
import T.Tab8.Page27360
import T.Tab8.Page27400
import T.Tab8.Page27440
import T.Tab8.Page27480
import T.Tab8.Page27520
import T.Tab8.Page27560
import T.Tab8.Page27600
import T.Tab8.Page27640
import T.Tab8.Page27680
import T.Tab8.Page27720
import T.Tab8.Page27760
import T.Tab8.Page27800
import T.Tab8.Page27840
import T.Tab8.Page27880
import T.Tab8.Page27920
import T.Tab8.Page27960

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub27200 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub27200.done (Solved 8 T B) :=
  (Book.pair 27600 (Book.pair 27400 (Book.pair 27280 (Book.pair 27240 (okPart27200 o pay) (okPart27240 o pay)) (Book.pair 27320 (okPart27280 o pay) (Book.pair 27360 (okPart27320 o pay) (okPart27360 o pay)))) (Book.pair 27480 (Book.pair 27440 (okPart27400 o pay) (okPart27440 o pay)) (Book.pair 27520 (okPart27480 o pay) (Book.pair 27560 (okPart27520 o pay) (okPart27560 o pay))))) (Book.pair 27800 (Book.pair 27680 (Book.pair 27640 (okPart27600 o pay) (okPart27640 o pay)) (Book.pair 27720 (okPart27680 o pay) (Book.pair 27760 (okPart27720 o pay) (okPart27760 o pay)))) (Book.pair 27880 (Book.pair 27840 (okPart27800 o pay) (okPart27840 o pay)) (Book.pair 27920 (okPart27880 o pay) (Book.pair 27960 (okPart27920 o pay) (okPart27960 o pay))))))

end MelissenBridge.Graphs.C8
