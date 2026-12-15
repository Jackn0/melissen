import T.Tab10.C7.Page467508
import T.Tab10.C7.Page467536
import T.Tab10.C7.Page467570
import T.Tab10.C7.Page467594
import T.Tab10.C7.Page467614
import T.Tab10.C7.Page467668
import T.Tab10.C7.Page467713
import T.Tab10.C7.Page467753
import T.Tab10.C7.Page467786
import T.Tab10.C7.Page467844
import T.Tab10.C7.Page467903
import T.Tab10.C7.Page467963
import T.Tab10.C7.Page468019
import T.Tab10.C7.Page468081
import T.Tab10.C7.Page468134
import T.Tab10.C7.Page468181

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub467508 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub467508.done (Solved 10 T B) :=
  (Book.pair 467786 (Book.pair 467614 (Book.pair 467570 (Book.pair 467536 (okPart467508 o pay) (okPart467536 o pay)) (Book.pair 467594 (okPart467570 o pay) (okPart467594 o pay))) (Book.pair 467713 (Book.pair 467668 (okPart467614 o pay) (okPart467668 o pay)) (Book.pair 467753 (okPart467713 o pay) (okPart467753 o pay)))) (Book.pair 468019 (Book.pair 467903 (Book.pair 467844 (okPart467786 o pay) (okPart467844 o pay)) (Book.pair 467963 (okPart467903 o pay) (okPart467963 o pay))) (Book.pair 468134 (Book.pair 468081 (okPart468019 o pay) (okPart468081 o pay)) (Book.pair 468181 (okPart468134 o pay) (okPart468181 o pay)))))

end MelissenBridge.Graphs.C10
