import T.Tab10.C19.Book
import T.Tab10.C19.Bundle1245184
import T.Tab10.C19.Bundle1245933
import T.Tab10.C19.Bundle1246767
import T.Tab10.C19.Bundle1247506
import T.Tab10.C19.Bundle1248335
import T.Tab10.C19.Bundle1249137
import T.Tab10.C19.Bundle1249832
import T.Tab10.C19.Bundle1250724
import T.Tab10.C19.Bundle1251349

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter19 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : chapter19.done (Solved 10 T B) :=
  (Book.pair 1248335 (Book.pair 1246767 (Book.pair 1245933 (okSub1245184 o pay) (okSub1245933 o pay)) (Book.pair 1247506 (okSub1246767 o pay) (okSub1247506 o pay))) (Book.pair 1249832 (Book.pair 1249137 (okSub1248335 o pay) (okSub1249137 o pay)) (Book.pair 1250724 (okSub1249832 o pay) (Book.pair 1251349 (okSub1250724 o pay) (okSub1251349 o pay)))))

end MelissenBridge.Graphs.C10
