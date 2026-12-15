import T.Tab8.Page20000
import T.Tab8.Page20040
import T.Tab8.Page20080
import T.Tab8.Page20120
import T.Tab8.Page20160
import T.Tab8.Page20200
import T.Tab8.Page20240
import T.Tab8.Page20280
import T.Tab8.Page20320
import T.Tab8.Page20360
import T.Tab8.Page20400
import T.Tab8.Page20440
import T.Tab8.Page20480
import T.Tab8.Page20520
import T.Tab8.Page20560
import T.Tab8.Page20600
import T.Tab8.Page20640
import T.Tab8.Page20680
import T.Tab8.Page20720
import T.Tab8.Page20760

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub20000 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub20000.done (Solved 8 T B) :=
  (Book.pair 20400 (Book.pair 20200 (Book.pair 20080 (Book.pair 20040 (okPart20000 o pay) (okPart20040 o pay)) (Book.pair 20120 (okPart20080 o pay) (Book.pair 20160 (okPart20120 o pay) (okPart20160 o pay)))) (Book.pair 20280 (Book.pair 20240 (okPart20200 o pay) (okPart20240 o pay)) (Book.pair 20320 (okPart20280 o pay) (Book.pair 20360 (okPart20320 o pay) (okPart20360 o pay))))) (Book.pair 20600 (Book.pair 20480 (Book.pair 20440 (okPart20400 o pay) (okPart20440 o pay)) (Book.pair 20520 (okPart20480 o pay) (Book.pair 20560 (okPart20520 o pay) (okPart20560 o pay)))) (Book.pair 20680 (Book.pair 20640 (okPart20600 o pay) (okPart20640 o pay)) (Book.pair 20720 (okPart20680 o pay) (Book.pair 20760 (okPart20720 o pay) (okPart20760 o pay))))))

end MelissenBridge.Graphs.C8
