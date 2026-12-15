import T.Tab9.C3.Page200948
import T.Tab9.C3.Page200984
import T.Tab9.C3.Page201019
import T.Tab9.C3.Page201064
import T.Tab9.C3.Page201104
import T.Tab9.C3.Page201134
import T.Tab9.C3.Page201179
import T.Tab9.C3.Page201219
import T.Tab9.C3.Page201256
import T.Tab9.C3.Page201293
import T.Tab9.C3.Page201330
import T.Tab9.C3.Page201373
import T.Tab9.C3.Page201396
import T.Tab9.C3.Page201421
import T.Tab9.C3.Page201454
import T.Tab9.C3.Page201494

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub200948 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub200948.done (Solved 9 T B) :=
  (Book.pair 201256 (Book.pair 201104 (Book.pair 201019 (Book.pair 200984 (okPart200948 o pay) (okPart200984 o pay)) (Book.pair 201064 (okPart201019 o pay) (okPart201064 o pay))) (Book.pair 201179 (Book.pair 201134 (okPart201104 o pay) (okPart201134 o pay)) (Book.pair 201219 (okPart201179 o pay) (okPart201219 o pay)))) (Book.pair 201396 (Book.pair 201330 (Book.pair 201293 (okPart201256 o pay) (okPart201293 o pay)) (Book.pair 201373 (okPart201330 o pay) (okPart201373 o pay))) (Book.pair 201454 (Book.pair 201421 (okPart201396 o pay) (okPart201421 o pay)) (Book.pair 201494 (okPart201454 o pay) (okPart201494 o pay)))))

end MelissenBridge.Graphs.C9
