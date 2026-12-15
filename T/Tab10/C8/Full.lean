import T.Tab10.C8.Book
import T.Tab10.C8.Bundle524288
import T.Tab10.C8.Bundle525141
import T.Tab10.C8.Bundle526010
import T.Tab10.C8.Bundle526798
import T.Tab10.C8.Bundle527619
import T.Tab10.C8.Bundle528387
import T.Tab10.C8.Bundle529274
import T.Tab10.C8.Bundle529944
import T.Tab10.C8.Bundle530524
import T.Tab10.C8.Bundle531189
import T.Tab10.C8.Bundle532012
import T.Tab10.C8.Bundle532855
import T.Tab10.C8.Bundle533670
import T.Tab10.C8.Bundle534488
import T.Tab10.C8.Bundle535315

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter8 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : chapter8.done (Solved 10 T B) :=
  (Book.pair 529944 (Book.pair 526798 (Book.pair 525141 (okSub524288 o pay) (Book.pair 526010 (okSub525141 o pay) (okSub526010 o pay))) (Book.pair 528387 (Book.pair 527619 (okSub526798 o pay) (okSub527619 o pay)) (Book.pair 529274 (okSub528387 o pay) (okSub529274 o pay)))) (Book.pair 532855 (Book.pair 531189 (Book.pair 530524 (okSub529944 o pay) (okSub530524 o pay)) (Book.pair 532012 (okSub531189 o pay) (okSub532012 o pay))) (Book.pair 534488 (Book.pair 533670 (okSub532855 o pay) (okSub533670 o pay)) (Book.pair 535315 (okSub534488 o pay) (okSub535315 o pay)))))

end MelissenBridge.Graphs.C10
