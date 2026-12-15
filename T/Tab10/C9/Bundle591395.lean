import T.Tab10.C9.Page591395
import T.Tab10.C9.Page591442
import T.Tab10.C9.Page591495
import T.Tab10.C9.Page591553
import T.Tab10.C9.Page591615
import T.Tab10.C9.Page591670
import T.Tab10.C9.Page591726
import T.Tab10.C9.Page591784
import T.Tab10.C9.Page591840
import T.Tab10.C9.Page591891
import T.Tab10.C9.Page591931
import T.Tab10.C9.Page591974
import T.Tab10.C9.Page592014
import T.Tab10.C9.Page592052
import T.Tab10.C9.Page592109
import T.Tab10.C9.Page592167

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub591395 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub591395.done (Solved 10 T B) :=
  (Book.pair 591840 (Book.pair 591615 (Book.pair 591495 (Book.pair 591442 (okPart591395 o pay) (okPart591442 o pay)) (Book.pair 591553 (okPart591495 o pay) (okPart591553 o pay))) (Book.pair 591726 (Book.pair 591670 (okPart591615 o pay) (okPart591670 o pay)) (Book.pair 591784 (okPart591726 o pay) (okPart591784 o pay)))) (Book.pair 592014 (Book.pair 591931 (Book.pair 591891 (okPart591840 o pay) (okPart591891 o pay)) (Book.pair 591974 (okPart591931 o pay) (okPart591974 o pay))) (Book.pair 592109 (Book.pair 592052 (okPart592014 o pay) (okPart592052 o pay)) (Book.pair 592167 (okPart592109 o pay) (okPart592167 o pay)))))

end MelissenBridge.Graphs.C10
