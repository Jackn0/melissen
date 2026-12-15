import T.Tab10.C11.Page726957
import T.Tab10.C11.Page727007
import T.Tab10.C11.Page727060
import T.Tab10.C11.Page727116
import T.Tab10.C11.Page727164
import T.Tab10.C11.Page727209
import T.Tab10.C11.Page727258
import T.Tab10.C11.Page727313
import T.Tab10.C11.Page727371
import T.Tab10.C11.Page727421
import T.Tab10.C11.Page727467
import T.Tab10.C11.Page727524
import T.Tab10.C11.Page727578
import T.Tab10.C11.Page727625
import T.Tab10.C11.Page727681
import T.Tab10.C11.Page727739

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub726957 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub726957.done (Solved 10 T B) :=
  (Book.pair 727371 (Book.pair 727164 (Book.pair 727060 (Book.pair 727007 (okPart726957 o pay) (okPart727007 o pay)) (Book.pair 727116 (okPart727060 o pay) (okPart727116 o pay))) (Book.pair 727258 (Book.pair 727209 (okPart727164 o pay) (okPart727209 o pay)) (Book.pair 727313 (okPart727258 o pay) (okPart727313 o pay)))) (Book.pair 727578 (Book.pair 727467 (Book.pair 727421 (okPart727371 o pay) (okPart727421 o pay)) (Book.pair 727524 (okPart727467 o pay) (okPart727524 o pay))) (Book.pair 727681 (Book.pair 727625 (okPart727578 o pay) (okPart727625 o pay)) (Book.pair 727739 (okPart727681 o pay) (okPart727739 o pay)))))

end MelissenBridge.Graphs.C10
