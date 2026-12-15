import T.Fast9.Complete
import T.Tab9.Full

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further

theorem sorted_upper {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B)
    (P : Packing T 9) (opt : P.RigidOptimal) :
    P.area ≤ B := Fast.exhaustAll (solutions o pay) P opt

end MelissenBridge.Graphs.C9
