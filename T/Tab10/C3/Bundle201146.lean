import T.Tab10.C3.Page201146
import T.Tab10.C3.Page201210
import T.Tab10.C3.Page201268
import T.Tab10.C3.Page201332
import T.Tab10.C3.Page201393
import T.Tab10.C3.Page201444
import T.Tab10.C3.Page201491
import T.Tab10.C3.Page201544
import T.Tab10.C3.Page201595
import T.Tab10.C3.Page201639
import T.Tab10.C3.Page201695
import T.Tab10.C3.Page201754
import T.Tab10.C3.Page201805
import T.Tab10.C3.Page201844
import T.Tab10.C3.Page201918
import T.Tab10.C3.Page201981

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub201146 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub201146.done (Solved 10 T B) :=
  (Book.pair 201595 (Book.pair 201393 (Book.pair 201268 (Book.pair 201210 (okPart201146 o pay) (okPart201210 o pay)) (Book.pair 201332 (okPart201268 o pay) (okPart201332 o pay))) (Book.pair 201491 (Book.pair 201444 (okPart201393 o pay) (okPart201444 o pay)) (Book.pair 201544 (okPart201491 o pay) (okPart201544 o pay)))) (Book.pair 201805 (Book.pair 201695 (Book.pair 201639 (okPart201595 o pay) (okPart201639 o pay)) (Book.pair 201754 (okPart201695 o pay) (okPart201754 o pay))) (Book.pair 201918 (Book.pair 201844 (okPart201805 o pay) (okPart201844 o pay)) (Book.pair 201981 (okPart201918 o pay) (okPart201981 o pay)))))

end MelissenBridge.Graphs.C10
