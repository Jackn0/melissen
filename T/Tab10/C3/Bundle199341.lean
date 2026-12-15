import T.Tab10.C3.Page199341
import T.Tab10.C3.Page199428
import T.Tab10.C3.Page199501
import T.Tab10.C3.Page199563
import T.Tab10.C3.Page199617
import T.Tab10.C3.Page199660
import T.Tab10.C3.Page199694
import T.Tab10.C3.Page199754
import T.Tab10.C3.Page199797
import T.Tab10.C3.Page199845
import T.Tab10.C3.Page199907
import T.Tab10.C3.Page199954
import T.Tab10.C3.Page199990
import T.Tab10.C3.Page200024
import T.Tab10.C3.Page200074
import T.Tab10.C3.Page200128

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub199341 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub199341.done (Solved 10 T B) :=
  (Book.pair 199797 (Book.pair 199617 (Book.pair 199501 (Book.pair 199428 (okPart199341 o pay) (okPart199428 o pay)) (Book.pair 199563 (okPart199501 o pay) (okPart199563 o pay))) (Book.pair 199694 (Book.pair 199660 (okPart199617 o pay) (okPart199660 o pay)) (Book.pair 199754 (okPart199694 o pay) (okPart199754 o pay)))) (Book.pair 199990 (Book.pair 199907 (Book.pair 199845 (okPart199797 o pay) (okPart199845 o pay)) (Book.pair 199954 (okPart199907 o pay) (okPart199954 o pay))) (Book.pair 200074 (Book.pair 200024 (okPart199990 o pay) (okPart200024 o pay)) (Book.pair 200128 (okPart200074 o pay) (okPart200128 o pay)))))

end MelissenBridge.Graphs.C10
