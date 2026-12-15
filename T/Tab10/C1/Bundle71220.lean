import T.Tab10.C1.Page71220
import T.Tab10.C1.Page71286
import T.Tab10.C1.Page71344
import T.Tab10.C1.Page71406
import T.Tab10.C1.Page71471
import T.Tab10.C1.Page71535
import T.Tab10.C1.Page71596
import T.Tab10.C1.Page71656
import T.Tab10.C1.Page71698
import T.Tab10.C1.Page71758
import T.Tab10.C1.Page71819
import T.Tab10.C1.Page71881
import T.Tab10.C1.Page71945
import T.Tab10.C1.Page71992
import T.Tab10.C1.Page72036
import T.Tab10.C1.Page72075

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub71220 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub71220.done (Solved 10 T B) :=
  (Book.pair 71698 (Book.pair 71471 (Book.pair 71344 (Book.pair 71286 (okPart71220 o pay) (okPart71286 o pay)) (Book.pair 71406 (okPart71344 o pay) (okPart71406 o pay))) (Book.pair 71596 (Book.pair 71535 (okPart71471 o pay) (okPart71535 o pay)) (Book.pair 71656 (okPart71596 o pay) (okPart71656 o pay)))) (Book.pair 71945 (Book.pair 71819 (Book.pair 71758 (okPart71698 o pay) (okPart71758 o pay)) (Book.pair 71881 (okPart71819 o pay) (okPart71881 o pay))) (Book.pair 72036 (Book.pair 71992 (okPart71945 o pay) (okPart71992 o pay)) (Book.pair 72075 (okPart72036 o pay) (okPart72075 o pay)))))

end MelissenBridge.Graphs.C10
