import T.Tab10.C10.Page660160
import T.Tab10.C10.Page660197
import T.Tab10.C10.Page660232
import T.Tab10.C10.Page660262
import T.Tab10.C10.Page660297
import T.Tab10.C10.Page660332
import T.Tab10.C10.Page660366
import T.Tab10.C10.Page660394
import T.Tab10.C10.Page660438
import T.Tab10.C10.Page660488
import T.Tab10.C10.Page660543
import T.Tab10.C10.Page660593
import T.Tab10.C10.Page660641
import T.Tab10.C10.Page660737
import T.Tab10.C10.Page660779
import T.Tab10.C10.Page660824

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub660160 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub660160.done (Solved 10 T B) :=
  (Book.pair 660438 (Book.pair 660297 (Book.pair 660232 (Book.pair 660197 (okPart660160 o pay) (okPart660197 o pay)) (Book.pair 660262 (okPart660232 o pay) (okPart660262 o pay))) (Book.pair 660366 (Book.pair 660332 (okPart660297 o pay) (okPart660332 o pay)) (Book.pair 660394 (okPart660366 o pay) (okPart660394 o pay)))) (Book.pair 660641 (Book.pair 660543 (Book.pair 660488 (okPart660438 o pay) (okPart660488 o pay)) (Book.pair 660593 (okPart660543 o pay) (okPart660593 o pay))) (Book.pair 660779 (Book.pair 660737 (okPart660641 o pay) (okPart660737 o pay)) (Book.pair 660824 (okPart660779 o pay) (okPart660824 o pay)))))

end MelissenBridge.Graphs.C10
