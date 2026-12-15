import T.Tab9.C2.Page140320
import T.Tab9.C2.Page140362
import T.Tab9.C2.Page140398
import T.Tab9.C2.Page140437
import T.Tab9.C2.Page140481
import T.Tab9.C2.Page140525
import T.Tab9.C2.Page140562
import T.Tab9.C2.Page140601
import T.Tab9.C2.Page140637
import T.Tab9.C2.Page140678
import T.Tab9.C2.Page140724
import T.Tab9.C2.Page140782
import T.Tab9.C2.Page140851
import T.Tab9.C2.Page140897
import T.Tab9.C2.Page140932
import T.Tab9.C2.Page140968

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub140320 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub140320.done (Solved 9 T B) :=
  (Book.pair 140637 (Book.pair 140481 (Book.pair 140398 (Book.pair 140362 (okPart140320 o pay) (okPart140362 o pay)) (Book.pair 140437 (okPart140398 o pay) (okPart140437 o pay))) (Book.pair 140562 (Book.pair 140525 (okPart140481 o pay) (okPart140525 o pay)) (Book.pair 140601 (okPart140562 o pay) (okPart140601 o pay)))) (Book.pair 140851 (Book.pair 140724 (Book.pair 140678 (okPart140637 o pay) (okPart140678 o pay)) (Book.pair 140782 (okPart140724 o pay) (okPart140782 o pay))) (Book.pair 140932 (Book.pair 140897 (okPart140851 o pay) (okPart140897 o pay)) (Book.pair 140968 (okPart140932 o pay) (okPart140968 o pay)))))

end MelissenBridge.Graphs.C9
