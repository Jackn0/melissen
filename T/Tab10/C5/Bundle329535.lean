import T.Tab10.C5.Page329535
import T.Tab10.C5.Page329603
import T.Tab10.C5.Page329665
import T.Tab10.C5.Page329715
import T.Tab10.C5.Page329774
import T.Tab10.C5.Page329824
import T.Tab10.C5.Page329881
import T.Tab10.C5.Page329910
import T.Tab10.C5.Page329960
import T.Tab10.C5.Page330023
import T.Tab10.C5.Page330080
import T.Tab10.C5.Page330127
import T.Tab10.C5.Page330149
import T.Tab10.C5.Page330178
import T.Tab10.C5.Page330219
import T.Tab10.C5.Page330255

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub329535 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub329535.done (Solved 10 T B) :=
  (Book.pair 329960 (Book.pair 329774 (Book.pair 329665 (Book.pair 329603 (okPart329535 o pay) (okPart329603 o pay)) (Book.pair 329715 (okPart329665 o pay) (okPart329715 o pay))) (Book.pair 329881 (Book.pair 329824 (okPart329774 o pay) (okPart329824 o pay)) (Book.pair 329910 (okPart329881 o pay) (okPart329910 o pay)))) (Book.pair 330149 (Book.pair 330080 (Book.pair 330023 (okPart329960 o pay) (okPart330023 o pay)) (Book.pair 330127 (okPart330080 o pay) (okPart330127 o pay))) (Book.pair 330219 (Book.pair 330178 (okPart330149 o pay) (okPart330178 o pay)) (Book.pair 330255 (okPart330219 o pay) (okPart330255 o pay)))))

end MelissenBridge.Graphs.C10
