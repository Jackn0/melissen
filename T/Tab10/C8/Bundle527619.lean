import T.Tab10.C8.Page527619
import T.Tab10.C8.Page527654
import T.Tab10.C8.Page527693
import T.Tab10.C8.Page527735
import T.Tab10.C8.Page527767
import T.Tab10.C8.Page527795
import T.Tab10.C8.Page527842
import T.Tab10.C8.Page527895
import T.Tab10.C8.Page527937
import T.Tab10.C8.Page527983
import T.Tab10.C8.Page528053
import T.Tab10.C8.Page528117
import T.Tab10.C8.Page528181
import T.Tab10.C8.Page528243
import T.Tab10.C8.Page528307
import T.Tab10.C8.Page528349

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub527619 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub527619.done (Solved 10 T B) :=
  (Book.pair 527937 (Book.pair 527767 (Book.pair 527693 (Book.pair 527654 (okPart527619 o pay) (okPart527654 o pay)) (Book.pair 527735 (okPart527693 o pay) (okPart527735 o pay))) (Book.pair 527842 (Book.pair 527795 (okPart527767 o pay) (okPart527795 o pay)) (Book.pair 527895 (okPart527842 o pay) (okPart527895 o pay)))) (Book.pair 528181 (Book.pair 528053 (Book.pair 527983 (okPart527937 o pay) (okPart527983 o pay)) (Book.pair 528117 (okPart528053 o pay) (okPart528117 o pay))) (Book.pair 528307 (Book.pair 528243 (okPart528181 o pay) (okPart528243 o pay)) (Book.pair 528349 (okPart528307 o pay) (okPart528349 o pay)))))

end MelissenBridge.Graphs.C10
