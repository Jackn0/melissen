import T.Tab10.C4.Page263073
import T.Tab10.C4.Page263142
import T.Tab10.C4.Page263204
import T.Tab10.C4.Page263252
import T.Tab10.C4.Page263286
import T.Tab10.C4.Page263317
import T.Tab10.C4.Page263367
import T.Tab10.C4.Page263419
import T.Tab10.C4.Page263467
import T.Tab10.C4.Page263482
import T.Tab10.C4.Page263540
import T.Tab10.C4.Page263604
import T.Tab10.C4.Page263675
import T.Tab10.C4.Page263743
import T.Tab10.C4.Page263797
import T.Tab10.C4.Page263849

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub263073 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub263073.done (Solved 10 T B) :=
  (Book.pair 263467 (Book.pair 263286 (Book.pair 263204 (Book.pair 263142 (okPart263073 o pay) (okPart263142 o pay)) (Book.pair 263252 (okPart263204 o pay) (okPart263252 o pay))) (Book.pair 263367 (Book.pair 263317 (okPart263286 o pay) (okPart263317 o pay)) (Book.pair 263419 (okPart263367 o pay) (okPart263419 o pay)))) (Book.pair 263675 (Book.pair 263540 (Book.pair 263482 (okPart263467 o pay) (okPart263482 o pay)) (Book.pair 263604 (okPart263540 o pay) (okPart263604 o pay))) (Book.pair 263797 (Book.pair 263743 (okPart263675 o pay) (okPart263743 o pay)) (Book.pair 263849 (okPart263797 o pay) (okPart263849 o pay)))))

end MelissenBridge.Graphs.C10
