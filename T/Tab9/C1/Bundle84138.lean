import T.Tab9.C1.Page84138
import T.Tab9.C1.Page84189
import T.Tab9.C1.Page84235
import T.Tab9.C1.Page84278

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub84138 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub84138.done (Solved 9 T B) :=
  (Book.pair 84235 (Book.pair 84189 (okPart84138 o pay) (okPart84189 o pay)) (Book.pair 84278 (okPart84235 o pay) (okPart84278 o pay)))

end MelissenBridge.Graphs.C9
