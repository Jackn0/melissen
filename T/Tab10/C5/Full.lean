import T.Tab10.C5.Book
import T.Tab10.C5.Bundle327680
import T.Tab10.C5.Bundle328591
import T.Tab10.C5.Bundle329535
import T.Tab10.C5.Bundle330315
import T.Tab10.C5.Bundle331213
import T.Tab10.C5.Bundle332170
import T.Tab10.C5.Bundle333082
import T.Tab10.C5.Bundle333903
import T.Tab10.C5.Bundle334732
import T.Tab10.C5.Bundle335611
import T.Tab10.C5.Bundle336551
import T.Tab10.C5.Bundle337420

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter5 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : chapter5.done (Solved 10 T B) :=
  (Book.pair 333082 (Book.pair 330315 (Book.pair 328591 (okSub327680 o pay) (Book.pair 329535 (okSub328591 o pay) (okSub329535 o pay))) (Book.pair 331213 (okSub330315 o pay) (Book.pair 332170 (okSub331213 o pay) (okSub332170 o pay)))) (Book.pair 335611 (Book.pair 333903 (okSub333082 o pay) (Book.pair 334732 (okSub333903 o pay) (okSub334732 o pay))) (Book.pair 336551 (okSub335611 o pay) (Book.pair 337420 (okSub336551 o pay) (okSub337420 o pay)))))

end MelissenBridge.Graphs.C10
