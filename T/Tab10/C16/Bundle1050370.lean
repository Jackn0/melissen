import T.Tab10.C16.Page1050370
import T.Tab10.C16.Page1050428
import T.Tab10.C16.Page1050484
import T.Tab10.C16.Page1050535
import T.Tab10.C16.Page1050575
import T.Tab10.C16.Page1050634
import T.Tab10.C16.Page1050669
import T.Tab10.C16.Page1050709
import T.Tab10.C16.Page1050741
import T.Tab10.C16.Page1050769
import T.Tab10.C16.Page1050794
import T.Tab10.C16.Page1050827
import T.Tab10.C16.Page1050865
import T.Tab10.C16.Page1050902
import T.Tab10.C16.Page1050944
import T.Tab10.C16.Page1050985

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub1050370 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub1050370.done (Solved 10 T B) :=
  (Book.pair 1050741 (Book.pair 1050575 (Book.pair 1050484 (Book.pair 1050428 (okPart1050370 o pay) (okPart1050428 o pay)) (Book.pair 1050535 (okPart1050484 o pay) (okPart1050535 o pay))) (Book.pair 1050669 (Book.pair 1050634 (okPart1050575 o pay) (okPart1050634 o pay)) (Book.pair 1050709 (okPart1050669 o pay) (okPart1050709 o pay)))) (Book.pair 1050865 (Book.pair 1050794 (Book.pair 1050769 (okPart1050741 o pay) (okPart1050769 o pay)) (Book.pair 1050827 (okPart1050794 o pay) (okPart1050827 o pay))) (Book.pair 1050944 (Book.pair 1050902 (okPart1050865 o pay) (okPart1050902 o pay)) (Book.pair 1050985 (okPart1050944 o pay) (okPart1050985 o pay)))))

end MelissenBridge.Graphs.C10
