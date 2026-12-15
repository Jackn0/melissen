import T.Tab10.C16.Book
import T.Tab10.C16.Bundle1048576
import T.Tab10.C16.Bundle1049530
import T.Tab10.C16.Bundle1050370
import T.Tab10.C16.Bundle1051032
import T.Tab10.C16.Bundle1051662
import T.Tab10.C16.Bundle1052468
import T.Tab10.C16.Bundle1053318
import T.Tab10.C16.Bundle1054108
import T.Tab10.C16.Bundle1054767
import T.Tab10.C16.Bundle1055439
import T.Tab10.C16.Bundle1056291
import T.Tab10.C16.Bundle1057066

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter16 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : chapter16.done (Solved 10 T B) :=
  (Book.pair 1053318 (Book.pair 1051032 (Book.pair 1049530 (okSub1048576 o pay) (Book.pair 1050370 (okSub1049530 o pay) (okSub1050370 o pay))) (Book.pair 1051662 (okSub1051032 o pay) (Book.pair 1052468 (okSub1051662 o pay) (okSub1052468 o pay)))) (Book.pair 1055439 (Book.pair 1054108 (okSub1053318 o pay) (Book.pair 1054767 (okSub1054108 o pay) (okSub1054767 o pay))) (Book.pair 1056291 (okSub1055439 o pay) (Book.pair 1057066 (okSub1056291 o pay) (okSub1057066 o pay)))))

end MelissenBridge.Graphs.C10
