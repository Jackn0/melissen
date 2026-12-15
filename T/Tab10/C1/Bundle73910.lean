import T.Tab10.C1.Page73910
import T.Tab10.C1.Page73973
import T.Tab10.C1.Page74046
import T.Tab10.C1.Page74114
import T.Tab10.C1.Page74160
import T.Tab10.C1.Page74204
import T.Tab10.C1.Page74266
import T.Tab10.C1.Page74337
import T.Tab10.C1.Page74412
import T.Tab10.C1.Page74480
import T.Tab10.C1.Page74541

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub73910 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub73910.done (Solved 10 T B) :=
  (Book.pair 74204 (Book.pair 74046 (Book.pair 73973 (okPart73910 o pay) (okPart73973 o pay)) (Book.pair 74114 (okPart74046 o pay) (Book.pair 74160 (okPart74114 o pay) (okPart74160 o pay)))) (Book.pair 74412 (Book.pair 74266 (okPart74204 o pay) (Book.pair 74337 (okPart74266 o pay) (okPart74337 o pay))) (Book.pair 74480 (okPart74412 o pay) (Book.pair 74541 (okPart74480 o pay) (okPart74541 o pay)))))

end MelissenBridge.Graphs.C10
