import T.Tab10.C8.Page526010
import T.Tab10.C8.Page526064
import T.Tab10.C8.Page526112
import T.Tab10.C8.Page526169
import T.Tab10.C8.Page526231
import T.Tab10.C8.Page526286
import T.Tab10.C8.Page526349
import T.Tab10.C8.Page526406
import T.Tab10.C8.Page526459
import T.Tab10.C8.Page526511
import T.Tab10.C8.Page526550
import T.Tab10.C8.Page526600
import T.Tab10.C8.Page526643
import T.Tab10.C8.Page526663
import T.Tab10.C8.Page526685
import T.Tab10.C8.Page526744

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub526010 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub526010.done (Solved 10 T B) :=
  (Book.pair 526459 (Book.pair 526231 (Book.pair 526112 (Book.pair 526064 (okPart526010 o pay) (okPart526064 o pay)) (Book.pair 526169 (okPart526112 o pay) (okPart526169 o pay))) (Book.pair 526349 (Book.pair 526286 (okPart526231 o pay) (okPart526286 o pay)) (Book.pair 526406 (okPart526349 o pay) (okPart526406 o pay)))) (Book.pair 526643 (Book.pair 526550 (Book.pair 526511 (okPart526459 o pay) (okPart526511 o pay)) (Book.pair 526600 (okPart526550 o pay) (okPart526600 o pay))) (Book.pair 526685 (Book.pair 526663 (okPart526643 o pay) (okPart526663 o pay)) (Book.pair 526744 (okPart526685 o pay) (okPart526744 o pay)))))

end MelissenBridge.Graphs.C10
