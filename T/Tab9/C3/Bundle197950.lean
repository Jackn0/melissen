import T.Tab9.C3.Page197950
import T.Tab9.C3.Page197992
import T.Tab9.C3.Page198040
import T.Tab9.C3.Page198091
import T.Tab9.C3.Page198158
import T.Tab9.C3.Page198201
import T.Tab9.C3.Page198242
import T.Tab9.C3.Page198286
import T.Tab9.C3.Page198324
import T.Tab9.C3.Page198360
import T.Tab9.C3.Page198396
import T.Tab9.C3.Page198439
import T.Tab9.C3.Page198478
import T.Tab9.C3.Page198515
import T.Tab9.C3.Page198553
import T.Tab9.C3.Page198596

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub197950 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub197950.done (Solved 9 T B) :=
  (Book.pair 198324 (Book.pair 198158 (Book.pair 198040 (Book.pair 197992 (okPart197950 o pay) (okPart197992 o pay)) (Book.pair 198091 (okPart198040 o pay) (okPart198091 o pay))) (Book.pair 198242 (Book.pair 198201 (okPart198158 o pay) (okPart198201 o pay)) (Book.pair 198286 (okPart198242 o pay) (okPart198286 o pay)))) (Book.pair 198478 (Book.pair 198396 (Book.pair 198360 (okPart198324 o pay) (okPart198360 o pay)) (Book.pair 198439 (okPart198396 o pay) (okPart198439 o pay))) (Book.pair 198553 (Book.pair 198515 (okPart198478 o pay) (okPart198515 o pay)) (Book.pair 198596 (okPart198553 o pay) (okPart198596 o pay)))))

end MelissenBridge.Graphs.C9
