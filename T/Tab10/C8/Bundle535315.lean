import T.Tab10.C8.Page535315
import T.Tab10.C8.Page535371
import T.Tab10.C8.Page535426

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub535315 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub535315.done (Solved 10 T B) :=
  (Book.pair 535371 (okPart535315 o pay) (Book.pair 535426 (okPart535371 o pay) (okPart535426 o pay)))

end MelissenBridge.Graphs.C10
