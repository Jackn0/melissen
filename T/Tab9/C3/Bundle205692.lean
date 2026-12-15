import T.Tab9.C3.Page205692
import T.Tab9.C3.Page205747
import T.Tab9.C3.Page205792
import T.Tab9.C3.Page205840
import T.Tab9.C3.Page205886
import T.Tab9.C3.Page205925
import T.Tab9.C3.Page205970
import T.Tab9.C3.Page206017
import T.Tab9.C3.Page206056
import T.Tab9.C3.Page206094
import T.Tab9.C3.Page206134
import T.Tab9.C3.Page206176
import T.Tab9.C3.Page206209
import T.Tab9.C3.Page206238
import T.Tab9.C3.Page206264
import T.Tab9.C3.Page206293

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub205692 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub205692.done (Solved 9 T B) :=
  (Book.pair 206056 (Book.pair 205886 (Book.pair 205792 (Book.pair 205747 (okPart205692 o pay) (okPart205747 o pay)) (Book.pair 205840 (okPart205792 o pay) (okPart205840 o pay))) (Book.pair 205970 (Book.pair 205925 (okPart205886 o pay) (okPart205925 o pay)) (Book.pair 206017 (okPart205970 o pay) (okPart206017 o pay)))) (Book.pair 206209 (Book.pair 206134 (Book.pair 206094 (okPart206056 o pay) (okPart206094 o pay)) (Book.pair 206176 (okPart206134 o pay) (okPart206176 o pay))) (Book.pair 206264 (Book.pair 206238 (okPart206209 o pay) (okPart206238 o pay)) (Book.pair 206293 (okPart206264 o pay) (okPart206293 o pay)))))

end MelissenBridge.Graphs.C9
