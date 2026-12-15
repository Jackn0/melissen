import T.Tab9.C2.Page146086
import T.Tab9.C2.Page146143
import T.Tab9.C2.Page146177
import T.Tab9.C2.Page146208
import T.Tab9.C2.Page146242
import T.Tab9.C2.Page146268
import T.Tab9.C2.Page146290
import T.Tab9.C2.Page146317
import T.Tab9.C2.Page146347
import T.Tab9.C2.Page146383
import T.Tab9.C2.Page146428
import T.Tab9.C2.Page146486
import T.Tab9.C2.Page146524
import T.Tab9.C2.Page146559
import T.Tab9.C2.Page146605
import T.Tab9.C2.Page146662

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub146086 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub146086.done (Solved 9 T B) :=
  (Book.pair 146347 (Book.pair 146242 (Book.pair 146177 (Book.pair 146143 (okPart146086 o pay) (okPart146143 o pay)) (Book.pair 146208 (okPart146177 o pay) (okPart146208 o pay))) (Book.pair 146290 (Book.pair 146268 (okPart146242 o pay) (okPart146268 o pay)) (Book.pair 146317 (okPart146290 o pay) (okPart146317 o pay)))) (Book.pair 146524 (Book.pair 146428 (Book.pair 146383 (okPart146347 o pay) (okPart146383 o pay)) (Book.pair 146486 (okPart146428 o pay) (okPart146486 o pay))) (Book.pair 146605 (Book.pair 146559 (okPart146524 o pay) (okPart146559 o pay)) (Book.pair 146662 (okPart146605 o pay) (okPart146662 o pay)))))

end MelissenBridge.Graphs.C9
