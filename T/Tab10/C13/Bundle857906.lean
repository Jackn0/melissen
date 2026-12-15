import T.Tab10.C13.Page857906
import T.Tab10.C13.Page857942
import T.Tab10.C13.Page858005
import T.Tab10.C13.Page858066
import T.Tab10.C13.Page858116
import T.Tab10.C13.Page858161
import T.Tab10.C13.Page858209
import T.Tab10.C13.Page858266
import T.Tab10.C13.Page858311
import T.Tab10.C13.Page858361
import T.Tab10.C13.Page858405
import T.Tab10.C13.Page858443
import T.Tab10.C13.Page858485
import T.Tab10.C13.Page858541
import T.Tab10.C13.Page858591
import T.Tab10.C13.Page858638

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub857906 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub857906.done (Solved 10 T B) :=
  (Book.pair 858311 (Book.pair 858116 (Book.pair 858005 (Book.pair 857942 (okPart857906 o pay) (okPart857942 o pay)) (Book.pair 858066 (okPart858005 o pay) (okPart858066 o pay))) (Book.pair 858209 (Book.pair 858161 (okPart858116 o pay) (okPart858161 o pay)) (Book.pair 858266 (okPart858209 o pay) (okPart858266 o pay)))) (Book.pair 858485 (Book.pair 858405 (Book.pair 858361 (okPart858311 o pay) (okPart858361 o pay)) (Book.pair 858443 (okPart858405 o pay) (okPart858443 o pay))) (Book.pair 858591 (Book.pair 858541 (okPart858485 o pay) (okPart858541 o pay)) (Book.pair 858638 (okPart858591 o pay) (okPart858638 o pay)))))

end MelissenBridge.Graphs.C10
