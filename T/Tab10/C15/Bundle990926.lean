import T.Tab10.C15.Page990926
import T.Tab10.C15.Page990980
import T.Tab10.C15.Page991040
import T.Tab10.C15.Page991101
import T.Tab10.C15.Page991166
import T.Tab10.C15.Page991208
import T.Tab10.C15.Page991262
import T.Tab10.C15.Page991304
import T.Tab10.C15.Page991337
import T.Tab10.C15.Page991373
import T.Tab10.C15.Page991418
import T.Tab10.C15.Page991474
import T.Tab10.C15.Page991524
import T.Tab10.C15.Page991572
import T.Tab10.C15.Page991621
import T.Tab10.C15.Page991673

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub990926 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub990926.done (Solved 10 T B) :=
  (Book.pair 991337 (Book.pair 991166 (Book.pair 991040 (Book.pair 990980 (okPart990926 o pay) (okPart990980 o pay)) (Book.pair 991101 (okPart991040 o pay) (okPart991101 o pay))) (Book.pair 991262 (Book.pair 991208 (okPart991166 o pay) (okPart991208 o pay)) (Book.pair 991304 (okPart991262 o pay) (okPart991304 o pay)))) (Book.pair 991524 (Book.pair 991418 (Book.pair 991373 (okPart991337 o pay) (okPart991373 o pay)) (Book.pair 991474 (okPart991418 o pay) (okPart991474 o pay))) (Book.pair 991621 (Book.pair 991572 (okPart991524 o pay) (okPart991572 o pay)) (Book.pair 991673 (okPart991621 o pay) (okPart991673 o pay)))))

end MelissenBridge.Graphs.C10
