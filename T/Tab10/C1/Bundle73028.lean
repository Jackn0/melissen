import T.Tab10.C1.Page73028
import T.Tab10.C1.Page73106
import T.Tab10.C1.Page73163
import T.Tab10.C1.Page73213
import T.Tab10.C1.Page73265
import T.Tab10.C1.Page73326
import T.Tab10.C1.Page73384
import T.Tab10.C1.Page73442
import T.Tab10.C1.Page73497
import T.Tab10.C1.Page73551
import T.Tab10.C1.Page73609
import T.Tab10.C1.Page73660
import T.Tab10.C1.Page73707
import T.Tab10.C1.Page73751
import T.Tab10.C1.Page73797
import T.Tab10.C1.Page73840

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub73028 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub73028.done (Solved 10 T B) :=
  (Book.pair 73497 (Book.pair 73265 (Book.pair 73163 (Book.pair 73106 (okPart73028 o pay) (okPart73106 o pay)) (Book.pair 73213 (okPart73163 o pay) (okPart73213 o pay))) (Book.pair 73384 (Book.pair 73326 (okPart73265 o pay) (okPart73326 o pay)) (Book.pair 73442 (okPart73384 o pay) (okPart73442 o pay)))) (Book.pair 73707 (Book.pair 73609 (Book.pair 73551 (okPart73497 o pay) (okPart73551 o pay)) (Book.pair 73660 (okPart73609 o pay) (okPart73660 o pay))) (Book.pair 73797 (Book.pair 73751 (okPart73707 o pay) (okPart73751 o pay)) (Book.pair 73840 (okPart73797 o pay) (okPart73840 o pay)))))

end MelissenBridge.Graphs.C10
