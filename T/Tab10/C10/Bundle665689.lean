import T.Tab10.C10.Page665689
import T.Tab10.C10.Page665725
import T.Tab10.C10.Page665765

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub665689 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub665689.done (Solved 10 T B) :=
  (Book.pair 665725 (okPart665689 o pay) (Book.pair 665765 (okPart665725 o pay) (okPart665765 o pay)))

end MelissenBridge.Graphs.C10
