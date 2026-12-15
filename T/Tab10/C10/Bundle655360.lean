import T.Tab10.C10.Page655360
import T.Tab10.C10.Page655409
import T.Tab10.C10.Page655456
import T.Tab10.C10.Page655502
import T.Tab10.C10.Page655545
import T.Tab10.C10.Page655583
import T.Tab10.C10.Page655628
import T.Tab10.C10.Page655675
import T.Tab10.C10.Page655731
import T.Tab10.C10.Page655784
import T.Tab10.C10.Page655835
import T.Tab10.C10.Page655888
import T.Tab10.C10.Page655939
import T.Tab10.C10.Page655996
import T.Tab10.C10.Page656046
import T.Tab10.C10.Page656096

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub655360 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub655360.done (Solved 10 T B) :=
  (Book.pair 655731 (Book.pair 655545 (Book.pair 655456 (Book.pair 655409 (okPart655360 o pay) (okPart655409 o pay)) (Book.pair 655502 (okPart655456 o pay) (okPart655502 o pay))) (Book.pair 655628 (Book.pair 655583 (okPart655545 o pay) (okPart655583 o pay)) (Book.pair 655675 (okPart655628 o pay) (okPart655675 o pay)))) (Book.pair 655939 (Book.pair 655835 (Book.pair 655784 (okPart655731 o pay) (okPart655784 o pay)) (Book.pair 655888 (okPart655835 o pay) (okPart655888 o pay))) (Book.pair 656046 (Book.pair 655996 (okPart655939 o pay) (okPart655996 o pay)) (Book.pair 656096 (okPart656046 o pay) (okPart656096 o pay)))))

end MelissenBridge.Graphs.C10
