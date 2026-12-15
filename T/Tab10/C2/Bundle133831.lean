import T.Tab10.C2.Page133831
import T.Tab10.C2.Page133891
import T.Tab10.C2.Page133955
import T.Tab10.C2.Page134015
import T.Tab10.C2.Page134080
import T.Tab10.C2.Page134143
import T.Tab10.C2.Page134199
import T.Tab10.C2.Page134255
import T.Tab10.C2.Page134315
import T.Tab10.C2.Page134372
import T.Tab10.C2.Page134433
import T.Tab10.C2.Page134481
import T.Tab10.C2.Page134541
import T.Tab10.C2.Page134589
import T.Tab10.C2.Page134646
import T.Tab10.C2.Page134693

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub133831 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub133831.done (Solved 10 T B) :=
  (Book.pair 134315 (Book.pair 134080 (Book.pair 133955 (Book.pair 133891 (okPart133831 o pay) (okPart133891 o pay)) (Book.pair 134015 (okPart133955 o pay) (okPart134015 o pay))) (Book.pair 134199 (Book.pair 134143 (okPart134080 o pay) (okPart134143 o pay)) (Book.pair 134255 (okPart134199 o pay) (okPart134255 o pay)))) (Book.pair 134541 (Book.pair 134433 (Book.pair 134372 (okPart134315 o pay) (okPart134372 o pay)) (Book.pair 134481 (okPart134433 o pay) (okPart134481 o pay))) (Book.pair 134646 (Book.pair 134589 (okPart134541 o pay) (okPart134589 o pay)) (Book.pair 134693 (okPart134646 o pay) (okPart134693 o pay)))))

end MelissenBridge.Graphs.C10
