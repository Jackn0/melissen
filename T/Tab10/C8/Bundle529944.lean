import T.Tab10.C8.Page529944
import T.Tab10.C8.Page530001
import T.Tab10.C8.Page530057
import T.Tab10.C8.Page530106
import T.Tab10.C8.Page530141
import T.Tab10.C8.Page530175
import T.Tab10.C8.Page530206
import T.Tab10.C8.Page530239
import T.Tab10.C8.Page530280
import T.Tab10.C8.Page530319
import T.Tab10.C8.Page530358
import T.Tab10.C8.Page530404
import T.Tab10.C8.Page530432
import T.Tab10.C8.Page530456
import T.Tab10.C8.Page530479
import T.Tab10.C8.Page530500

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub529944 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub529944.done (Solved 10 T B) :=
  (Book.pair 530280 (Book.pair 530141 (Book.pair 530057 (Book.pair 530001 (okPart529944 o pay) (okPart530001 o pay)) (Book.pair 530106 (okPart530057 o pay) (okPart530106 o pay))) (Book.pair 530206 (Book.pair 530175 (okPart530141 o pay) (okPart530175 o pay)) (Book.pair 530239 (okPart530206 o pay) (okPart530239 o pay)))) (Book.pair 530432 (Book.pair 530358 (Book.pair 530319 (okPart530280 o pay) (okPart530319 o pay)) (Book.pair 530404 (okPart530358 o pay) (okPart530404 o pay))) (Book.pair 530479 (Book.pair 530456 (okPart530432 o pay) (okPart530456 o pay)) (Book.pair 530500 (okPart530479 o pay) (okPart530500 o pay)))))

end MelissenBridge.Graphs.C10
