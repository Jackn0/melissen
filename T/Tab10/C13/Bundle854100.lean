import T.Tab10.C13.Page854100
import T.Tab10.C13.Page854151
import T.Tab10.C13.Page854199
import T.Tab10.C13.Page854250
import T.Tab10.C13.Page854310
import T.Tab10.C13.Page854359
import T.Tab10.C13.Page854408
import T.Tab10.C13.Page854440
import T.Tab10.C13.Page854478
import T.Tab10.C13.Page854507
import T.Tab10.C13.Page854531
import T.Tab10.C13.Page854565
import T.Tab10.C13.Page854600
import T.Tab10.C13.Page854634
import T.Tab10.C13.Page854673
import T.Tab10.C13.Page854718

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub854100 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub854100.done (Solved 10 T B) :=
  (Book.pair 854478 (Book.pair 854310 (Book.pair 854199 (Book.pair 854151 (okPart854100 o pay) (okPart854151 o pay)) (Book.pair 854250 (okPart854199 o pay) (okPart854250 o pay))) (Book.pair 854408 (Book.pair 854359 (okPart854310 o pay) (okPart854359 o pay)) (Book.pair 854440 (okPart854408 o pay) (okPart854440 o pay)))) (Book.pair 854600 (Book.pair 854531 (Book.pair 854507 (okPart854478 o pay) (okPart854507 o pay)) (Book.pair 854565 (okPart854531 o pay) (okPart854565 o pay))) (Book.pair 854673 (Book.pair 854634 (okPart854600 o pay) (okPart854634 o pay)) (Book.pair 854718 (okPart854673 o pay) (okPart854718 o pay)))))

end MelissenBridge.Graphs.C10
