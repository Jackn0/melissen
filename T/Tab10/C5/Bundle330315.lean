import T.Tab10.C5.Page330315
import T.Tab10.C5.Page330371
import T.Tab10.C5.Page330433
import T.Tab10.C5.Page330491
import T.Tab10.C5.Page330543
import T.Tab10.C5.Page330592
import T.Tab10.C5.Page330641
import T.Tab10.C5.Page330691
import T.Tab10.C5.Page330740
import T.Tab10.C5.Page330792
import T.Tab10.C5.Page330845
import T.Tab10.C5.Page330901
import T.Tab10.C5.Page330966
import T.Tab10.C5.Page331024
import T.Tab10.C5.Page331076
import T.Tab10.C5.Page331136

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub330315 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub330315.done (Solved 10 T B) :=
  (Book.pair 330740 (Book.pair 330543 (Book.pair 330433 (Book.pair 330371 (okPart330315 o pay) (okPart330371 o pay)) (Book.pair 330491 (okPart330433 o pay) (okPart330491 o pay))) (Book.pair 330641 (Book.pair 330592 (okPart330543 o pay) (okPart330592 o pay)) (Book.pair 330691 (okPart330641 o pay) (okPart330691 o pay)))) (Book.pair 330966 (Book.pair 330845 (Book.pair 330792 (okPart330740 o pay) (okPart330792 o pay)) (Book.pair 330901 (okPart330845 o pay) (okPart330901 o pay))) (Book.pair 331076 (Book.pair 331024 (okPart330966 o pay) (okPart331024 o pay)) (Book.pair 331136 (okPart331076 o pay) (okPart331136 o pay)))))

end MelissenBridge.Graphs.C10
