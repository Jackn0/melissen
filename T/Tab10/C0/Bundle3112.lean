import T.Tab10.C0.Page3112
import T.Tab10.C0.Page3166
import T.Tab10.C0.Page3224
import T.Tab10.C0.Page3280
import T.Tab10.C0.Page3334
import T.Tab10.C0.Page3403
import T.Tab10.C0.Page3487
import T.Tab10.C0.Page3550
import T.Tab10.C0.Page3607
import T.Tab10.C0.Page3680
import T.Tab10.C0.Page3760
import T.Tab10.C0.Page3822
import T.Tab10.C0.Page3886
import T.Tab10.C0.Page3955
import T.Tab10.C0.Page4017
import T.Tab10.C0.Page4097

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub3112 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub3112.done (Solved 10 T B) :=
  (Book.pair 3607 (Book.pair 3334 (Book.pair 3224 (Book.pair 3166 (okPart3112 o pay) (okPart3166 o pay)) (Book.pair 3280 (okPart3224 o pay) (okPart3280 o pay))) (Book.pair 3487 (Book.pair 3403 (okPart3334 o pay) (okPart3403 o pay)) (Book.pair 3550 (okPart3487 o pay) (okPart3550 o pay)))) (Book.pair 3886 (Book.pair 3760 (Book.pair 3680 (okPart3607 o pay) (okPart3680 o pay)) (Book.pair 3822 (okPart3760 o pay) (okPart3822 o pay))) (Book.pair 4017 (Book.pair 3955 (okPart3886 o pay) (okPart3955 o pay)) (Book.pair 4097 (okPart4017 o pay) (okPart4097 o pay)))))

end MelissenBridge.Graphs.C10
