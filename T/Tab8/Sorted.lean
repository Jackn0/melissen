import T.Fast8.Complete
import T.Tab8.Full

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further

theorem sorted_upper {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B)
    (P : Packing T 8) (opt : P.RigidOptimal) :
    P.area ≤ B := Fast.exhaustAll (solutions o pay) P opt

end MelissenBridge.Graphs.C8
