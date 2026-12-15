import T.Tab10.C11.Page722958
import T.Tab10.C11.Page723012
import T.Tab10.C11.Page723089
import T.Tab10.C11.Page723159
import T.Tab10.C11.Page723217
import T.Tab10.C11.Page723278
import T.Tab10.C11.Page723341
import T.Tab10.C11.Page723389
import T.Tab10.C11.Page723431
import T.Tab10.C11.Page723472
import T.Tab10.C11.Page723522
import T.Tab10.C11.Page723575
import T.Tab10.C11.Page723622
import T.Tab10.C11.Page723672
import T.Tab10.C11.Page723706
import T.Tab10.C11.Page723734

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub722958 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub722958.done (Solved 10 T B) :=
  (Book.pair 723431 (Book.pair 723217 (Book.pair 723089 (Book.pair 723012 (okPart722958 o pay) (okPart723012 o pay)) (Book.pair 723159 (okPart723089 o pay) (okPart723159 o pay))) (Book.pair 723341 (Book.pair 723278 (okPart723217 o pay) (okPart723278 o pay)) (Book.pair 723389 (okPart723341 o pay) (okPart723389 o pay)))) (Book.pair 723622 (Book.pair 723522 (Book.pair 723472 (okPart723431 o pay) (okPart723472 o pay)) (Book.pair 723575 (okPart723522 o pay) (okPart723575 o pay))) (Book.pair 723706 (Book.pair 723672 (okPart723622 o pay) (okPart723672 o pay)) (Book.pair 723734 (okPart723706 o pay) (okPart723734 o pay)))))

end MelissenBridge.Graphs.C10
