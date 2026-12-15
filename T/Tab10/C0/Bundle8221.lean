import T.Tab10.C0.Page8221
import T.Tab10.C0.Page8289
import T.Tab10.C0.Page8359
import T.Tab10.C0.Page8429
import T.Tab10.C0.Page8492
import T.Tab10.C0.Page8557
import T.Tab10.C0.Page8623
import T.Tab10.C0.Page8692
import T.Tab10.C0.Page8754
import T.Tab10.C0.Page8825
import T.Tab10.C0.Page8895
import T.Tab10.C0.Page8975

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub8221 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub8221.done (Solved 10 T B) :=
  (Book.pair 8623 (Book.pair 8429 (Book.pair 8289 (okPart8221 o pay) (Book.pair 8359 (okPart8289 o pay) (okPart8359 o pay))) (Book.pair 8492 (okPart8429 o pay) (Book.pair 8557 (okPart8492 o pay) (okPart8557 o pay)))) (Book.pair 8825 (Book.pair 8692 (okPart8623 o pay) (Book.pair 8754 (okPart8692 o pay) (okPart8754 o pay))) (Book.pair 8895 (okPart8825 o pay) (Book.pair 8975 (okPart8895 o pay) (okPart8975 o pay)))))

end MelissenBridge.Graphs.C10
