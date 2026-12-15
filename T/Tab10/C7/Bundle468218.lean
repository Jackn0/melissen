import T.Tab10.C7.Page468218
import T.Tab10.C7.Page468266
import T.Tab10.C7.Page468303
import T.Tab10.C7.Page468346
import T.Tab10.C7.Page468405
import T.Tab10.C7.Page468456
import T.Tab10.C7.Page468510
import T.Tab10.C7.Page468567
import T.Tab10.C7.Page468622
import T.Tab10.C7.Page468671
import T.Tab10.C7.Page468715
import T.Tab10.C7.Page468759
import T.Tab10.C7.Page468801
import T.Tab10.C7.Page468855
import T.Tab10.C7.Page468906
import T.Tab10.C7.Page468959

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub468218 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub468218.done (Solved 10 T B) :=
  (Book.pair 468622 (Book.pair 468405 (Book.pair 468303 (Book.pair 468266 (okPart468218 o pay) (okPart468266 o pay)) (Book.pair 468346 (okPart468303 o pay) (okPart468346 o pay))) (Book.pair 468510 (Book.pair 468456 (okPart468405 o pay) (okPart468456 o pay)) (Book.pair 468567 (okPart468510 o pay) (okPart468567 o pay)))) (Book.pair 468801 (Book.pair 468715 (Book.pair 468671 (okPart468622 o pay) (okPart468671 o pay)) (Book.pair 468759 (okPart468715 o pay) (okPart468759 o pay))) (Book.pair 468906 (Book.pair 468855 (okPart468801 o pay) (okPart468855 o pay)) (Book.pair 468959 (okPart468906 o pay) (okPart468959 o pay)))))

end MelissenBridge.Graphs.C10
