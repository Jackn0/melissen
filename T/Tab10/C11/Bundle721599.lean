import T.Tab10.C11.Page721599
import T.Tab10.C11.Page721621
import T.Tab10.C11.Page721631
import T.Tab10.C11.Page721642
import T.Tab10.C11.Page721666
import T.Tab10.C11.Page721681
import T.Tab10.C11.Page721705
import T.Tab10.C11.Page721729
import T.Tab10.C11.Page721766
import T.Tab10.C11.Page721836
import T.Tab10.C11.Page721899
import T.Tab10.C11.Page721959
import T.Tab10.C11.Page722022
import T.Tab10.C11.Page722075
import T.Tab10.C11.Page722126
import T.Tab10.C11.Page722177

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub721599 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub721599.done (Solved 10 T B) :=
  (Book.pair 721766 (Book.pair 721666 (Book.pair 721631 (Book.pair 721621 (okPart721599 o pay) (okPart721621 o pay)) (Book.pair 721642 (okPart721631 o pay) (okPart721642 o pay))) (Book.pair 721705 (Book.pair 721681 (okPart721666 o pay) (okPart721681 o pay)) (Book.pair 721729 (okPart721705 o pay) (okPart721729 o pay)))) (Book.pair 722022 (Book.pair 721899 (Book.pair 721836 (okPart721766 o pay) (okPart721836 o pay)) (Book.pair 721959 (okPart721899 o pay) (okPart721959 o pay))) (Book.pair 722126 (Book.pair 722075 (okPart722022 o pay) (okPart722075 o pay)) (Book.pair 722177 (okPart722126 o pay) (okPart722177 o pay)))))

end MelissenBridge.Graphs.C10
