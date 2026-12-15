import T.Tab10.C0.Page4172
import T.Tab10.C0.Page4234
import T.Tab10.C0.Page4287
import T.Tab10.C0.Page4345
import T.Tab10.C0.Page4399
import T.Tab10.C0.Page4459
import T.Tab10.C0.Page4513
import T.Tab10.C0.Page4569
import T.Tab10.C0.Page4641
import T.Tab10.C0.Page4710
import T.Tab10.C0.Page4778
import T.Tab10.C0.Page4829
import T.Tab10.C0.Page4894
import T.Tab10.C0.Page4969
import T.Tab10.C0.Page5042
import T.Tab10.C0.Page5108

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub4172 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub4172.done (Solved 10 T B) :=
  (Book.pair 4641 (Book.pair 4399 (Book.pair 4287 (Book.pair 4234 (okPart4172 o pay) (okPart4234 o pay)) (Book.pair 4345 (okPart4287 o pay) (okPart4345 o pay))) (Book.pair 4513 (Book.pair 4459 (okPart4399 o pay) (okPart4459 o pay)) (Book.pair 4569 (okPart4513 o pay) (okPart4569 o pay)))) (Book.pair 4894 (Book.pair 4778 (Book.pair 4710 (okPart4641 o pay) (okPart4710 o pay)) (Book.pair 4829 (okPart4778 o pay) (okPart4829 o pay))) (Book.pair 5042 (Book.pair 4969 (okPart4894 o pay) (okPart4969 o pay)) (Book.pair 5108 (okPart5042 o pay) (okPart5108 o pay)))))

end MelissenBridge.Graphs.C10
