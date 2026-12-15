import T.Tab9.C4.Page265383
import T.Tab9.C4.Page265441
import T.Tab9.C4.Page265491
import T.Tab9.C4.Page265556
import T.Tab9.C4.Page265606
import T.Tab9.C4.Page265662
import T.Tab9.C4.Page265715
import T.Tab9.C4.Page265774
import T.Tab9.C4.Page265824
import T.Tab9.C4.Page265887
import T.Tab9.C4.Page265937
import T.Tab9.C4.Page265985
import T.Tab9.C4.Page266029
import T.Tab9.C4.Page266069
import T.Tab9.C4.Page266108
import T.Tab9.C4.Page266139

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub265383 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub265383.done (Solved 9 T B) :=
  (Book.pair 265824 (Book.pair 265606 (Book.pair 265491 (Book.pair 265441 (okPart265383 o pay) (okPart265441 o pay)) (Book.pair 265556 (okPart265491 o pay) (okPart265556 o pay))) (Book.pair 265715 (Book.pair 265662 (okPart265606 o pay) (okPart265662 o pay)) (Book.pair 265774 (okPart265715 o pay) (okPart265774 o pay)))) (Book.pair 266029 (Book.pair 265937 (Book.pair 265887 (okPart265824 o pay) (okPart265887 o pay)) (Book.pair 265985 (okPart265937 o pay) (okPart265985 o pay))) (Book.pair 266108 (Book.pair 266069 (okPart266029 o pay) (okPart266069 o pay)) (Book.pair 266139 (okPart266108 o pay) (okPart266139 o pay)))))

end MelissenBridge.Graphs.C9
