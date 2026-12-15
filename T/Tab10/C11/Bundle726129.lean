import T.Tab10.C11.Page726129
import T.Tab10.C11.Page726181
import T.Tab10.C11.Page726277
import T.Tab10.C11.Page726328
import T.Tab10.C11.Page726368
import T.Tab10.C11.Page726401
import T.Tab10.C11.Page726448
import T.Tab10.C11.Page726504
import T.Tab10.C11.Page726562
import T.Tab10.C11.Page726609
import T.Tab10.C11.Page726660
import T.Tab10.C11.Page726707
import T.Tab10.C11.Page726764
import T.Tab10.C11.Page726801
import T.Tab10.C11.Page726852
import T.Tab10.C11.Page726903

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub726129 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub726129.done (Solved 10 T B) :=
  (Book.pair 726562 (Book.pair 726368 (Book.pair 726277 (Book.pair 726181 (okPart726129 o pay) (okPart726181 o pay)) (Book.pair 726328 (okPart726277 o pay) (okPart726328 o pay))) (Book.pair 726448 (Book.pair 726401 (okPart726368 o pay) (okPart726401 o pay)) (Book.pair 726504 (okPart726448 o pay) (okPart726504 o pay)))) (Book.pair 726764 (Book.pair 726660 (Book.pair 726609 (okPart726562 o pay) (okPart726609 o pay)) (Book.pair 726707 (okPart726660 o pay) (okPart726707 o pay))) (Book.pair 726852 (Book.pair 726801 (okPart726764 o pay) (okPart726801 o pay)) (Book.pair 726903 (okPart726852 o pay) (okPart726903 o pay)))))

end MelissenBridge.Graphs.C10
