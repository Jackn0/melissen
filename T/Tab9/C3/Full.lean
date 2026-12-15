import T.Tab9.C3.Book
import T.Tab9.C3.Bundle196608
import T.Tab9.C3.Bundle197288
import T.Tab9.C3.Bundle197950
import T.Tab9.C3.Bundle198667
import T.Tab9.C3.Bundle199475
import T.Tab9.C3.Bundle200240
import T.Tab9.C3.Bundle200948
import T.Tab9.C3.Bundle201551
import T.Tab9.C3.Bundle202259
import T.Tab9.C3.Bundle202985
import T.Tab9.C3.Bundle203695
import T.Tab9.C3.Bundle204327
import T.Tab9.C3.Bundle204934
import T.Tab9.C3.Bundle205692
import T.Tab9.C3.Bundle206321

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter3 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : chapter3.done (Solved 9 T B) :=
  (Book.pair 201551 (Book.pair 198667 (Book.pair 197288 (okSub196608 o pay) (Book.pair 197950 (okSub197288 o pay) (okSub197950 o pay))) (Book.pair 200240 (Book.pair 199475 (okSub198667 o pay) (okSub199475 o pay)) (Book.pair 200948 (okSub200240 o pay) (okSub200948 o pay)))) (Book.pair 204327 (Book.pair 202985 (Book.pair 202259 (okSub201551 o pay) (okSub202259 o pay)) (Book.pair 203695 (okSub202985 o pay) (okSub203695 o pay))) (Book.pair 205692 (Book.pair 204934 (okSub204327 o pay) (okSub204934 o pay)) (Book.pair 206321 (okSub205692 o pay) (okSub206321 o pay)))))

end MelissenBridge.Graphs.C9
