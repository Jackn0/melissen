import T.Tab7.Symbols
import T.Fast7.Complete
import T.Tab7.CellsDone

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C7
open Malfatti Coding Coding.Tab7
open MelissenBridge.Model MelissenBridge.Further MelissenBridge.Cells

theorem solutions {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 7 B) :
    book.done (Solved 7 T B) :=
  assembled (symbols pay) (section1_valid o pay.funded) (section2_valid o pay.funded)

theorem sorted_upper {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 7 B)
    (P : Packing T 7) (opt : P.RigidOptimal) :
    P.area ≤ B := Fast.exhaustAll (solutions o pay) P opt

end MelissenBridge.Graphs.C7
