import T.Tab9.C5.Page330356
import T.Tab9.C5.Page330392
import T.Tab9.C5.Page330423
import T.Tab9.C5.Page330445
import T.Tab9.C5.Page330470
import T.Tab9.C5.Page330492
import T.Tab9.C5.Page330555
import T.Tab9.C5.Page330614
import T.Tab9.C5.Page330664
import T.Tab9.C5.Page330711
import T.Tab9.C5.Page330751
import T.Tab9.C5.Page330786
import T.Tab9.C5.Page330850
import T.Tab9.C5.Page330895
import T.Tab9.C5.Page330938
import T.Tab9.C5.Page330986

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub330356 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub330356.done (Solved 9 T B) :=
  (Book.pair 330664 (Book.pair 330470 (Book.pair 330423 (Book.pair 330392 (okPart330356 o pay) (okPart330392 o pay)) (Book.pair 330445 (okPart330423 o pay) (okPart330445 o pay))) (Book.pair 330555 (Book.pair 330492 (okPart330470 o pay) (okPart330492 o pay)) (Book.pair 330614 (okPart330555 o pay) (okPart330614 o pay)))) (Book.pair 330850 (Book.pair 330751 (Book.pair 330711 (okPart330664 o pay) (okPart330711 o pay)) (Book.pair 330786 (okPart330751 o pay) (okPart330786 o pay))) (Book.pair 330938 (Book.pair 330895 (okPart330850 o pay) (okPart330895 o pay)) (Book.pair 330986 (okPart330938 o pay) (okPart330986 o pay)))))

end MelissenBridge.Graphs.C9
