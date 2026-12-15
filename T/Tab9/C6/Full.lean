import T.Tab9.C6.Book
import T.Tab9.C6.Bundle393216
import T.Tab9.C6.Bundle393815
import T.Tab9.C6.Bundle394415
import T.Tab9.C6.Bundle395115
import T.Tab9.C6.Bundle395765
import T.Tab9.C6.Bundle396369
import T.Tab9.C6.Bundle397139
import T.Tab9.C6.Bundle397787
import T.Tab9.C6.Bundle398394
import T.Tab9.C6.Bundle399160
import T.Tab9.C6.Bundle399894
import T.Tab9.C6.Bundle400531
import T.Tab9.C6.Bundle401241
import T.Tab9.C6.Bundle401880
import T.Tab9.C6.Bundle402508

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter6 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : chapter6.done (Solved 9 T B) :=
  (Book.pair 397787 (Book.pair 395115 (Book.pair 393815 (okSub393216 o pay) (Book.pair 394415 (okSub393815 o pay) (okSub394415 o pay))) (Book.pair 396369 (Book.pair 395765 (okSub395115 o pay) (okSub395765 o pay)) (Book.pair 397139 (okSub396369 o pay) (okSub397139 o pay)))) (Book.pair 400531 (Book.pair 399160 (Book.pair 398394 (okSub397787 o pay) (okSub398394 o pay)) (Book.pair 399894 (okSub399160 o pay) (okSub399894 o pay))) (Book.pair 401880 (Book.pair 401241 (okSub400531 o pay) (okSub401241 o pay)) (Book.pair 402508 (okSub401880 o pay) (okSub402508 o pay)))))

end MelissenBridge.Graphs.C9
