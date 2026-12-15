import T.Tab8.Page9600
import T.Tab8.Page9640
import T.Tab8.Page9680
import T.Tab8.Page9720
import T.Tab8.Page9760
import T.Tab8.Page9800
import T.Tab8.Page9840
import T.Tab8.Page9880
import T.Tab8.Page9920
import T.Tab8.Page9960
import T.Tab8.Page10000
import T.Tab8.Page10040
import T.Tab8.Page10080
import T.Tab8.Page10120
import T.Tab8.Page10160
import T.Tab8.Page10200
import T.Tab8.Page10240
import T.Tab8.Page10280
import T.Tab8.Page10320
import T.Tab8.Page10360

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub9600 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub9600.done (Solved 8 T B) :=
  (Book.pair 10000 (Book.pair 9800 (Book.pair 9680 (Book.pair 9640 (okPart9600 o pay) (okPart9640 o pay)) (Book.pair 9720 (okPart9680 o pay) (Book.pair 9760 (okPart9720 o pay) (okPart9760 o pay)))) (Book.pair 9880 (Book.pair 9840 (okPart9800 o pay) (okPart9840 o pay)) (Book.pair 9920 (okPart9880 o pay) (Book.pair 9960 (okPart9920 o pay) (okPart9960 o pay))))) (Book.pair 10200 (Book.pair 10080 (Book.pair 10040 (okPart10000 o pay) (okPart10040 o pay)) (Book.pair 10120 (okPart10080 o pay) (Book.pair 10160 (okPart10120 o pay) (okPart10160 o pay)))) (Book.pair 10280 (Book.pair 10240 (okPart10200 o pay) (okPart10240 o pay)) (Book.pair 10320 (okPart10280 o pay) (Book.pair 10360 (okPart10320 o pay) (okPart10360 o pay))))))

end MelissenBridge.Graphs.C8
