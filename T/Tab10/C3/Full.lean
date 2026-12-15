import T.Tab10.C3.Book
import T.Tab10.C3.Bundle196608
import T.Tab10.C3.Bundle197494
import T.Tab10.C3.Bundle198413
import T.Tab10.C3.Bundle199341
import T.Tab10.C3.Bundle200171
import T.Tab10.C3.Bundle201146
import T.Tab10.C3.Bundle202033
import T.Tab10.C3.Bundle203055
import T.Tab10.C3.Bundle204005

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter3 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : chapter3.done (Solved 10 T B) :=
  (Book.pair 200171 (Book.pair 198413 (Book.pair 197494 (okSub196608 o pay) (okSub197494 o pay)) (Book.pair 199341 (okSub198413 o pay) (okSub199341 o pay))) (Book.pair 202033 (Book.pair 201146 (okSub200171 o pay) (okSub201146 o pay)) (Book.pair 203055 (okSub202033 o pay) (Book.pair 204005 (okSub203055 o pay) (okSub204005 o pay)))))

end MelissenBridge.Graphs.C10
