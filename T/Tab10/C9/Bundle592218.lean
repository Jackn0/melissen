import T.Tab10.C9.Page592218
import T.Tab10.C9.Page592275
import T.Tab10.C9.Page592336
import T.Tab10.C9.Page592382
import T.Tab10.C9.Page592434
import T.Tab10.C9.Page592480
import T.Tab10.C9.Page592537
import T.Tab10.C9.Page592593
import T.Tab10.C9.Page592634
import T.Tab10.C9.Page592663
import T.Tab10.C9.Page592688
import T.Tab10.C9.Page592726
import T.Tab10.C9.Page592768
import T.Tab10.C9.Page592810
import T.Tab10.C9.Page592851
import T.Tab10.C9.Page592896

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub592218 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub592218.done (Solved 10 T B) :=
  (Book.pair 592634 (Book.pair 592434 (Book.pair 592336 (Book.pair 592275 (okPart592218 o pay) (okPart592275 o pay)) (Book.pair 592382 (okPart592336 o pay) (okPart592382 o pay))) (Book.pair 592537 (Book.pair 592480 (okPart592434 o pay) (okPart592480 o pay)) (Book.pair 592593 (okPart592537 o pay) (okPart592593 o pay)))) (Book.pair 592768 (Book.pair 592688 (Book.pair 592663 (okPart592634 o pay) (okPart592663 o pay)) (Book.pair 592726 (okPart592688 o pay) (okPart592726 o pay))) (Book.pair 592851 (Book.pair 592810 (okPart592768 o pay) (okPart592810 o pay)) (Book.pair 592896 (okPart592851 o pay) (okPart592896 o pay)))))

end MelissenBridge.Graphs.C10
