import T.Tab9.C6.Page400531
import T.Tab9.C6.Page400573
import T.Tab9.C6.Page400604
import T.Tab9.C6.Page400643
import T.Tab9.C6.Page400669
import T.Tab9.C6.Page400702
import T.Tab9.C6.Page400745
import T.Tab9.C6.Page400787
import T.Tab9.C6.Page400822
import T.Tab9.C6.Page400876
import T.Tab9.C6.Page400926
import T.Tab9.C6.Page400979
import T.Tab9.C6.Page401035
import T.Tab9.C6.Page401081
import T.Tab9.C6.Page401128
import T.Tab9.C6.Page401185

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub400531 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub400531.done (Solved 9 T B) :=
  (Book.pair 400822 (Book.pair 400669 (Book.pair 400604 (Book.pair 400573 (okPart400531 o pay) (okPart400573 o pay)) (Book.pair 400643 (okPart400604 o pay) (okPart400643 o pay))) (Book.pair 400745 (Book.pair 400702 (okPart400669 o pay) (okPart400702 o pay)) (Book.pair 400787 (okPart400745 o pay) (okPart400787 o pay)))) (Book.pair 401035 (Book.pair 400926 (Book.pair 400876 (okPart400822 o pay) (okPart400876 o pay)) (Book.pair 400979 (okPart400926 o pay) (okPart400979 o pay))) (Book.pair 401128 (Book.pair 401081 (okPart401035 o pay) (okPart401081 o pay)) (Book.pair 401185 (okPart401128 o pay) (okPart401185 o pay)))))

end MelissenBridge.Graphs.C9
