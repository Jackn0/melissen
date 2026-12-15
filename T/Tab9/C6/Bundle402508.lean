import T.Tab9.C6.Page402508
import T.Tab9.C6.Page402536
import T.Tab9.C6.Page402577

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub402508 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub402508.done (Solved 9 T B) :=
  (Book.pair 402536 (okPart402508 o pay) (Book.pair 402577 (okPart402536 o pay) (okPart402577 o pay)))

end MelissenBridge.Graphs.C9
