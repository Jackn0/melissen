import T.Tab9.C5.Book
import T.Tab9.C5.Bundle327680
import T.Tab9.C5.Bundle328382
import T.Tab9.C5.Bundle328962
import T.Tab9.C5.Bundle329679
import T.Tab9.C5.Bundle330356
import T.Tab9.C5.Bundle331020
import T.Tab9.C5.Bundle331568
import T.Tab9.C5.Bundle332216
import T.Tab9.C5.Bundle332988
import T.Tab9.C5.Bundle333864
import T.Tab9.C5.Bundle334508
import T.Tab9.C5.Bundle335027

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter5 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : chapter5.done (Solved 9 T B) :=
  (Book.pair 331568 (Book.pair 329679 (Book.pair 328382 (okSub327680 o pay) (Book.pair 328962 (okSub328382 o pay) (okSub328962 o pay))) (Book.pair 330356 (okSub329679 o pay) (Book.pair 331020 (okSub330356 o pay) (okSub331020 o pay)))) (Book.pair 333864 (Book.pair 332216 (okSub331568 o pay) (Book.pair 332988 (okSub332216 o pay) (okSub332988 o pay))) (Book.pair 334508 (okSub333864 o pay) (Book.pair 335027 (okSub334508 o pay) (okSub335027 o pay)))))

end MelissenBridge.Graphs.C9
