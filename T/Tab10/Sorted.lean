import T.Fast10.Complete
import T.Tab10.Full

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further

theorem sorted_upper (prev : Stage 9) {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B)
    (P : Packing T 10) (opt : P.RigidOptimal) :
    P.area ≤ B := Exclude.conclude prev o pay (Fast.exhaustAll (solutions o pay)) P opt

end MelissenBridge.Graphs.C10
