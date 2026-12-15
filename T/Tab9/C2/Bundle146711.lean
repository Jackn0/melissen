import T.Tab9.C2.Page146711
import T.Tab9.C2.Page146762
import T.Tab9.C2.Page146806
import T.Tab9.C2.Page146851
import T.Tab9.C2.Page146897
import T.Tab9.C2.Page146940
import T.Tab9.C2.Page146987
import T.Tab9.C2.Page147036
import T.Tab9.C2.Page147084

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub146711 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub146711.done (Solved 9 T B) :=
  (Book.pair 146897 (Book.pair 146806 (Book.pair 146762 (okPart146711 o pay) (okPart146762 o pay)) (Book.pair 146851 (okPart146806 o pay) (okPart146851 o pay))) (Book.pair 146987 (Book.pair 146940 (okPart146897 o pay) (okPart146940 o pay)) (Book.pair 147036 (okPart146987 o pay) (Book.pair 147084 (okPart147036 o pay) (okPart147084 o pay)))))

end MelissenBridge.Graphs.C9
