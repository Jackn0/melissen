import T.Tab10.C5.Page327680
import T.Tab10.C5.Page327752
import T.Tab10.C5.Page327822
import T.Tab10.C5.Page327881
import T.Tab10.C5.Page327932
import T.Tab10.C5.Page327983
import T.Tab10.C5.Page328029
import T.Tab10.C5.Page328070
import T.Tab10.C5.Page328124
import T.Tab10.C5.Page328182
import T.Tab10.C5.Page328243
import T.Tab10.C5.Page328306
import T.Tab10.C5.Page328357
import T.Tab10.C5.Page328402
import T.Tab10.C5.Page328461
import T.Tab10.C5.Page328530

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub327680 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub327680.done (Solved 10 T B) :=
  (Book.pair 328124 (Book.pair 327932 (Book.pair 327822 (Book.pair 327752 (okPart327680 o pay) (okPart327752 o pay)) (Book.pair 327881 (okPart327822 o pay) (okPart327881 o pay))) (Book.pair 328029 (Book.pair 327983 (okPart327932 o pay) (okPart327983 o pay)) (Book.pair 328070 (okPart328029 o pay) (okPart328070 o pay)))) (Book.pair 328357 (Book.pair 328243 (Book.pair 328182 (okPart328124 o pay) (okPart328182 o pay)) (Book.pair 328306 (okPart328243 o pay) (okPart328306 o pay))) (Book.pair 328461 (Book.pair 328402 (okPart328357 o pay) (okPart328402 o pay)) (Book.pair 328530 (okPart328461 o pay) (okPart328530 o pay)))))

end MelissenBridge.Graphs.C10
