import T.Tab10.C10.Page659281
import T.Tab10.C10.Page659325
import T.Tab10.C10.Page659361
import T.Tab10.C10.Page659419
import T.Tab10.C10.Page659473
import T.Tab10.C10.Page659522
import T.Tab10.C10.Page659570
import T.Tab10.C10.Page659618
import T.Tab10.C10.Page659664
import T.Tab10.C10.Page659696
import T.Tab10.C10.Page659728
import T.Tab10.C10.Page659784
import T.Tab10.C10.Page659836
import T.Tab10.C10.Page659932
import T.Tab10.C10.Page660026
import T.Tab10.C10.Page660122

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub659281 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub659281.done (Solved 10 T B) :=
  (Book.pair 659664 (Book.pair 659473 (Book.pair 659361 (Book.pair 659325 (okPart659281 o pay) (okPart659325 o pay)) (Book.pair 659419 (okPart659361 o pay) (okPart659419 o pay))) (Book.pair 659570 (Book.pair 659522 (okPart659473 o pay) (okPart659522 o pay)) (Book.pair 659618 (okPart659570 o pay) (okPart659618 o pay)))) (Book.pair 659836 (Book.pair 659728 (Book.pair 659696 (okPart659664 o pay) (okPart659696 o pay)) (Book.pair 659784 (okPart659728 o pay) (okPart659784 o pay))) (Book.pair 660026 (Book.pair 659932 (okPart659836 o pay) (okPart659932 o pay)) (Book.pair 660122 (okPart660026 o pay) (okPart660122 o pay)))))

end MelissenBridge.Graphs.C10
