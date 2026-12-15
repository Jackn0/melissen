import T.Tab8.Page16800
import T.Tab8.Page16840
import T.Tab8.Page16880
import T.Tab8.Page16920
import T.Tab8.Page16960
import T.Tab8.Page17000
import T.Tab8.Page17040
import T.Tab8.Page17080
import T.Tab8.Page17120
import T.Tab8.Page17160
import T.Tab8.Page17200
import T.Tab8.Page17240
import T.Tab8.Page17280
import T.Tab8.Page17320
import T.Tab8.Page17360
import T.Tab8.Page17400
import T.Tab8.Page17440
import T.Tab8.Page17480
import T.Tab8.Page17520
import T.Tab8.Page17560

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub16800 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub16800.done (Solved 8 T B) :=
  (Book.pair 17200 (Book.pair 17000 (Book.pair 16880 (Book.pair 16840 (okPart16800 o pay) (okPart16840 o pay)) (Book.pair 16920 (okPart16880 o pay) (Book.pair 16960 (okPart16920 o pay) (okPart16960 o pay)))) (Book.pair 17080 (Book.pair 17040 (okPart17000 o pay) (okPart17040 o pay)) (Book.pair 17120 (okPart17080 o pay) (Book.pair 17160 (okPart17120 o pay) (okPart17160 o pay))))) (Book.pair 17400 (Book.pair 17280 (Book.pair 17240 (okPart17200 o pay) (okPart17240 o pay)) (Book.pair 17320 (okPart17280 o pay) (Book.pair 17360 (okPart17320 o pay) (okPart17360 o pay)))) (Book.pair 17480 (Book.pair 17440 (okPart17400 o pay) (okPart17440 o pay)) (Book.pair 17520 (okPart17480 o pay) (Book.pair 17560 (okPart17520 o pay) (okPart17560 o pay))))))

end MelissenBridge.Graphs.C8
