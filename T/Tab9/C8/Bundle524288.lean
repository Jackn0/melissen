import T.Tab9.C8.Page524288
import T.Tab9.C8.Page524323
import T.Tab9.C8.Page524390
import T.Tab9.C8.Page524445
import T.Tab9.C8.Page524491
import T.Tab9.C8.Page524537
import T.Tab9.C8.Page524571
import T.Tab9.C8.Page524602
import T.Tab9.C8.Page524652
import T.Tab9.C8.Page524700
import T.Tab9.C8.Page524750
import T.Tab9.C8.Page524827
import T.Tab9.C8.Page524862
import T.Tab9.C8.Page524896
import T.Tab9.C8.Page524939
import T.Tab9.C8.Page524989

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub524288 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub524288.done (Solved 9 T B) :=
  (Book.pair 524652 (Book.pair 524491 (Book.pair 524390 (Book.pair 524323 (okPart524288 o pay) (okPart524323 o pay)) (Book.pair 524445 (okPart524390 o pay) (okPart524445 o pay))) (Book.pair 524571 (Book.pair 524537 (okPart524491 o pay) (okPart524537 o pay)) (Book.pair 524602 (okPart524571 o pay) (okPart524602 o pay)))) (Book.pair 524862 (Book.pair 524750 (Book.pair 524700 (okPart524652 o pay) (okPart524700 o pay)) (Book.pair 524827 (okPart524750 o pay) (okPart524827 o pay))) (Book.pair 524939 (Book.pair 524896 (okPart524862 o pay) (okPart524896 o pay)) (Book.pair 524989 (okPart524939 o pay) (okPart524989 o pay)))))

end MelissenBridge.Graphs.C9
