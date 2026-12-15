import T.Tab10.C3.Page200171
import T.Tab10.C3.Page200215
import T.Tab10.C3.Page200266
import T.Tab10.C3.Page200326
import T.Tab10.C3.Page200375
import T.Tab10.C3.Page200433
import T.Tab10.C3.Page200494
import T.Tab10.C3.Page200553
import T.Tab10.C3.Page200602
import T.Tab10.C3.Page200678
import T.Tab10.C3.Page200741
import T.Tab10.C3.Page200799
import T.Tab10.C3.Page200850
import T.Tab10.C3.Page200925
import T.Tab10.C3.Page200993
import T.Tab10.C3.Page201067

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub200171 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub200171.done (Solved 10 T B) :=
  (Book.pair 200602 (Book.pair 200375 (Book.pair 200266 (Book.pair 200215 (okPart200171 o pay) (okPart200215 o pay)) (Book.pair 200326 (okPart200266 o pay) (okPart200326 o pay))) (Book.pair 200494 (Book.pair 200433 (okPart200375 o pay) (okPart200433 o pay)) (Book.pair 200553 (okPart200494 o pay) (okPart200553 o pay)))) (Book.pair 200850 (Book.pair 200741 (Book.pair 200678 (okPart200602 o pay) (okPart200678 o pay)) (Book.pair 200799 (okPart200741 o pay) (okPart200799 o pay))) (Book.pair 200993 (Book.pair 200925 (okPart200850 o pay) (okPart200925 o pay)) (Book.pair 201067 (okPart200993 o pay) (okPart201067 o pay)))))

end MelissenBridge.Graphs.C10
