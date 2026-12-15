import T.Tab9.C5.Page328962
import T.Tab9.C5.Page329001
import T.Tab9.C5.Page329030
import T.Tab9.C5.Page329050
import T.Tab9.C5.Page329081
import T.Tab9.C5.Page329118
import T.Tab9.C5.Page329164
import T.Tab9.C5.Page329207
import T.Tab9.C5.Page329273
import T.Tab9.C5.Page329330
import T.Tab9.C5.Page329374
import T.Tab9.C5.Page329438
import T.Tab9.C5.Page329490
import T.Tab9.C5.Page329539
import T.Tab9.C5.Page329583
import T.Tab9.C5.Page329636

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub328962 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub328962.done (Solved 9 T B) :=
  (Book.pair 329273 (Book.pair 329081 (Book.pair 329030 (Book.pair 329001 (okPart328962 o pay) (okPart329001 o pay)) (Book.pair 329050 (okPart329030 o pay) (okPart329050 o pay))) (Book.pair 329164 (Book.pair 329118 (okPart329081 o pay) (okPart329118 o pay)) (Book.pair 329207 (okPart329164 o pay) (okPart329207 o pay)))) (Book.pair 329490 (Book.pair 329374 (Book.pair 329330 (okPart329273 o pay) (okPart329330 o pay)) (Book.pair 329438 (okPart329374 o pay) (okPart329438 o pay))) (Book.pair 329583 (Book.pair 329539 (okPart329490 o pay) (okPart329539 o pay)) (Book.pair 329636 (okPart329583 o pay) (okPart329636 o pay)))))

end MelissenBridge.Graphs.C9
