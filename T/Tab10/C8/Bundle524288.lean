import T.Tab10.C8.Page524288
import T.Tab10.C8.Page524335
import T.Tab10.C8.Page524397
import T.Tab10.C8.Page524458
import T.Tab10.C8.Page524511
import T.Tab10.C8.Page524561
import T.Tab10.C8.Page524612
import T.Tab10.C8.Page524663
import T.Tab10.C8.Page524713
import T.Tab10.C8.Page524763
import T.Tab10.C8.Page524813
import T.Tab10.C8.Page524865
import T.Tab10.C8.Page524933
import T.Tab10.C8.Page524974
import T.Tab10.C8.Page525036
import T.Tab10.C8.Page525078

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub524288 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub524288.done (Solved 10 T B) :=
  (Book.pair 524713 (Book.pair 524511 (Book.pair 524397 (Book.pair 524335 (okPart524288 o pay) (okPart524335 o pay)) (Book.pair 524458 (okPart524397 o pay) (okPart524458 o pay))) (Book.pair 524612 (Book.pair 524561 (okPart524511 o pay) (okPart524561 o pay)) (Book.pair 524663 (okPart524612 o pay) (okPart524663 o pay)))) (Book.pair 524933 (Book.pair 524813 (Book.pair 524763 (okPart524713 o pay) (okPart524763 o pay)) (Book.pair 524865 (okPart524813 o pay) (okPart524865 o pay))) (Book.pair 525036 (Book.pair 524974 (okPart524933 o pay) (okPart524974 o pay)) (Book.pair 525078 (okPart525036 o pay) (okPart525078 o pay)))))

end MelissenBridge.Graphs.C10
