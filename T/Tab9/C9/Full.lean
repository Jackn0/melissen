import T.Tab9.C9.Book
import T.Tab9.C9.Bundle589824
import T.Tab9.C9.Bundle590487
import T.Tab9.C9.Bundle591094
import T.Tab9.C9.Bundle591877
import T.Tab9.C9.Bundle592555
import T.Tab9.C9.Bundle593002
import T.Tab9.C9.Bundle593578
import T.Tab9.C9.Bundle594318
import T.Tab9.C9.Bundle594993
import T.Tab9.C9.Bundle595558

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter9 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : chapter9.done (Solved 9 T B) :=
  (Book.pair 593002 (Book.pair 591094 (Book.pair 590487 (okSub589824 o pay) (okSub590487 o pay)) (Book.pair 591877 (okSub591094 o pay) (Book.pair 592555 (okSub591877 o pay) (okSub592555 o pay)))) (Book.pair 594318 (Book.pair 593578 (okSub593002 o pay) (okSub593578 o pay)) (Book.pair 594993 (okSub594318 o pay) (Book.pair 595558 (okSub594993 o pay) (okSub595558 o pay)))))

end MelissenBridge.Graphs.C9
