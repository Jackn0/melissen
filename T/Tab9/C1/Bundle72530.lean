import T.Tab9.C1.Page72530
import T.Tab9.C1.Page72562
import T.Tab9.C1.Page72594
import T.Tab9.C1.Page72632
import T.Tab9.C1.Page72674
import T.Tab9.C1.Page72714
import T.Tab9.C1.Page72746
import T.Tab9.C1.Page72780
import T.Tab9.C1.Page72848
import T.Tab9.C1.Page72930
import T.Tab9.C1.Page72984
import T.Tab9.C1.Page73042
import T.Tab9.C1.Page73084
import T.Tab9.C1.Page73150
import T.Tab9.C1.Page73226
import T.Tab9.C1.Page73274

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub72530 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub72530.done (Solved 9 T B) :=
  (Book.pair 72848 (Book.pair 72674 (Book.pair 72594 (Book.pair 72562 (okPart72530 o pay) (okPart72562 o pay)) (Book.pair 72632 (okPart72594 o pay) (okPart72632 o pay))) (Book.pair 72746 (Book.pair 72714 (okPart72674 o pay) (okPart72714 o pay)) (Book.pair 72780 (okPart72746 o pay) (okPart72780 o pay)))) (Book.pair 73084 (Book.pair 72984 (Book.pair 72930 (okPart72848 o pay) (okPart72930 o pay)) (Book.pair 73042 (okPart72984 o pay) (okPart73042 o pay))) (Book.pair 73226 (Book.pair 73150 (okPart73084 o pay) (okPart73150 o pay)) (Book.pair 73274 (okPart73226 o pay) (okPart73274 o pay)))))

end MelissenBridge.Graphs.C9
