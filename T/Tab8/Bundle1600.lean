import T.Tab8.Page1600
import T.Tab8.Page1640
import T.Tab8.Page1680
import T.Tab8.Page1720
import T.Tab8.Page1760
import T.Tab8.Page1800
import T.Tab8.Page1840
import T.Tab8.Page1880
import T.Tab8.Page1920
import T.Tab8.Page1960
import T.Tab8.Page2000
import T.Tab8.Page2040
import T.Tab8.Page2080
import T.Tab8.Page2120
import T.Tab8.Page2160
import T.Tab8.Page2200
import T.Tab8.Page2240
import T.Tab8.Page2280
import T.Tab8.Page2320
import T.Tab8.Page2360

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub1600 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub1600.done (Solved 8 T B) :=
  (Book.pair 2000 (Book.pair 1800 (Book.pair 1680 (Book.pair 1640 (okPart1600 o pay) (okPart1640 o pay)) (Book.pair 1720 (okPart1680 o pay) (Book.pair 1760 (okPart1720 o pay) (okPart1760 o pay)))) (Book.pair 1880 (Book.pair 1840 (okPart1800 o pay) (okPart1840 o pay)) (Book.pair 1920 (okPart1880 o pay) (Book.pair 1960 (okPart1920 o pay) (okPart1960 o pay))))) (Book.pair 2200 (Book.pair 2080 (Book.pair 2040 (okPart2000 o pay) (okPart2040 o pay)) (Book.pair 2120 (okPart2080 o pay) (Book.pair 2160 (okPart2120 o pay) (okPart2160 o pay)))) (Book.pair 2280 (Book.pair 2240 (okPart2200 o pay) (okPart2240 o pay)) (Book.pair 2320 (okPart2280 o pay) (Book.pair 2360 (okPart2320 o pay) (okPart2360 o pay))))))

end MelissenBridge.Graphs.C8
