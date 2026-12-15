import T.Tab10.C3.Page203055
import T.Tab10.C3.Page203133
import T.Tab10.C3.Page203208
import T.Tab10.C3.Page203260
import T.Tab10.C3.Page203307
import T.Tab10.C3.Page203352
import T.Tab10.C3.Page203406
import T.Tab10.C3.Page203457
import T.Tab10.C3.Page203512
import T.Tab10.C3.Page203566
import T.Tab10.C3.Page203614
import T.Tab10.C3.Page203678
import T.Tab10.C3.Page203755
import T.Tab10.C3.Page203821
import T.Tab10.C3.Page203876
import T.Tab10.C3.Page203926

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub203055 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub203055.done (Solved 10 T B) :=
  (Book.pair 203512 (Book.pair 203307 (Book.pair 203208 (Book.pair 203133 (okPart203055 o pay) (okPart203133 o pay)) (Book.pair 203260 (okPart203208 o pay) (okPart203260 o pay))) (Book.pair 203406 (Book.pair 203352 (okPart203307 o pay) (okPart203352 o pay)) (Book.pair 203457 (okPart203406 o pay) (okPart203457 o pay)))) (Book.pair 203755 (Book.pair 203614 (Book.pair 203566 (okPart203512 o pay) (okPart203566 o pay)) (Book.pair 203678 (okPart203614 o pay) (okPart203678 o pay))) (Book.pair 203876 (Book.pair 203821 (okPart203755 o pay) (okPart203821 o pay)) (Book.pair 203926 (okPart203876 o pay) (okPart203926 o pay)))))

end MelissenBridge.Graphs.C10
