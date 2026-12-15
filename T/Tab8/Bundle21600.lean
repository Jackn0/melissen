import T.Tab8.Page21600
import T.Tab8.Page21640
import T.Tab8.Page21680
import T.Tab8.Page21720
import T.Tab8.Page21760
import T.Tab8.Page21800
import T.Tab8.Page21840
import T.Tab8.Page21880
import T.Tab8.Page21920
import T.Tab8.Page21960
import T.Tab8.Page22000
import T.Tab8.Page22040
import T.Tab8.Page22080
import T.Tab8.Page22120
import T.Tab8.Page22160
import T.Tab8.Page22200
import T.Tab8.Page22240
import T.Tab8.Page22280
import T.Tab8.Page22320
import T.Tab8.Page22360

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub21600 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub21600.done (Solved 8 T B) :=
  (Book.pair 22000 (Book.pair 21800 (Book.pair 21680 (Book.pair 21640 (okPart21600 o pay) (okPart21640 o pay)) (Book.pair 21720 (okPart21680 o pay) (Book.pair 21760 (okPart21720 o pay) (okPart21760 o pay)))) (Book.pair 21880 (Book.pair 21840 (okPart21800 o pay) (okPart21840 o pay)) (Book.pair 21920 (okPart21880 o pay) (Book.pair 21960 (okPart21920 o pay) (okPart21960 o pay))))) (Book.pair 22200 (Book.pair 22080 (Book.pair 22040 (okPart22000 o pay) (okPart22040 o pay)) (Book.pair 22120 (okPart22080 o pay) (Book.pair 22160 (okPart22120 o pay) (okPart22160 o pay)))) (Book.pair 22280 (Book.pair 22240 (okPart22200 o pay) (okPart22240 o pay)) (Book.pair 22320 (okPart22280 o pay) (Book.pair 22360 (okPart22320 o pay) (okPart22360 o pay))))))

end MelissenBridge.Graphs.C8
