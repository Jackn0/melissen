import T.Tab10.C10.Book
import T.Tab10.C10.Bundle655360
import T.Tab10.C10.Bundle656156
import T.Tab10.C10.Bundle656920
import T.Tab10.C10.Bundle657691
import T.Tab10.C10.Bundle658500
import T.Tab10.C10.Bundle659281
import T.Tab10.C10.Bundle660160
import T.Tab10.C10.Bundle660873
import T.Tab10.C10.Bundle661704
import T.Tab10.C10.Bundle662461
import T.Tab10.C10.Bundle663118
import T.Tab10.C10.Bundle663901
import T.Tab10.C10.Bundle664856
import T.Tab10.C10.Bundle665689

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter10 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : chapter10.done (Solved 10 T B) :=
  (Book.pair 660873 (Book.pair 657691 (Book.pair 656156 (okSub655360 o pay) (Book.pair 656920 (okSub656156 o pay) (okSub656920 o pay))) (Book.pair 659281 (Book.pair 658500 (okSub657691 o pay) (okSub658500 o pay)) (Book.pair 660160 (okSub659281 o pay) (okSub660160 o pay)))) (Book.pair 663118 (Book.pair 661704 (okSub660873 o pay) (Book.pair 662461 (okSub661704 o pay) (okSub662461 o pay))) (Book.pair 664856 (Book.pair 663901 (okSub663118 o pay) (okSub663901 o pay)) (Book.pair 665689 (okSub664856 o pay) (okSub665689 o pay)))))

end MelissenBridge.Graphs.C10
