import T.Tab8.Page8000
import T.Tab8.Page8040
import T.Tab8.Page8080
import T.Tab8.Page8120
import T.Tab8.Page8160
import T.Tab8.Page8200
import T.Tab8.Page8240
import T.Tab8.Page8280
import T.Tab8.Page8320
import T.Tab8.Page8360
import T.Tab8.Page8400
import T.Tab8.Page8440
import T.Tab8.Page8480
import T.Tab8.Page8520
import T.Tab8.Page8560
import T.Tab8.Page8600
import T.Tab8.Page8640
import T.Tab8.Page8680
import T.Tab8.Page8720
import T.Tab8.Page8760

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub8000 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub8000.done (Solved 8 T B) :=
  (Book.pair 8400 (Book.pair 8200 (Book.pair 8080 (Book.pair 8040 (okPart8000 o pay) (okPart8040 o pay)) (Book.pair 8120 (okPart8080 o pay) (Book.pair 8160 (okPart8120 o pay) (okPart8160 o pay)))) (Book.pair 8280 (Book.pair 8240 (okPart8200 o pay) (okPart8240 o pay)) (Book.pair 8320 (okPart8280 o pay) (Book.pair 8360 (okPart8320 o pay) (okPart8360 o pay))))) (Book.pair 8600 (Book.pair 8480 (Book.pair 8440 (okPart8400 o pay) (okPart8440 o pay)) (Book.pair 8520 (okPart8480 o pay) (Book.pair 8560 (okPart8520 o pay) (okPart8560 o pay)))) (Book.pair 8680 (Book.pair 8640 (okPart8600 o pay) (okPart8640 o pay)) (Book.pair 8720 (okPart8680 o pay) (Book.pair 8760 (okPart8720 o pay) (okPart8760 o pay))))))

end MelissenBridge.Graphs.C8
