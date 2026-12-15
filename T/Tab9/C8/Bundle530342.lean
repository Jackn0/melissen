import T.Tab9.C8.Page530342
import T.Tab9.C8.Page530396
import T.Tab9.C8.Page530435
import T.Tab9.C8.Page530476
import T.Tab9.C8.Page530513
import T.Tab9.C8.Page530549
import T.Tab9.C8.Page530584
import T.Tab9.C8.Page530624
import T.Tab9.C8.Page530648
import T.Tab9.C8.Page530681
import T.Tab9.C8.Page530754
import T.Tab9.C8.Page530800
import T.Tab9.C8.Page530816
import T.Tab9.C8.Page530845
import T.Tab9.C8.Page530878
import T.Tab9.C8.Page530918

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub530342 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub530342.done (Solved 9 T B) :=
  (Book.pair 530648 (Book.pair 530513 (Book.pair 530435 (Book.pair 530396 (okPart530342 o pay) (okPart530396 o pay)) (Book.pair 530476 (okPart530435 o pay) (okPart530476 o pay))) (Book.pair 530584 (Book.pair 530549 (okPart530513 o pay) (okPart530549 o pay)) (Book.pair 530624 (okPart530584 o pay) (okPart530624 o pay)))) (Book.pair 530816 (Book.pair 530754 (Book.pair 530681 (okPart530648 o pay) (okPart530681 o pay)) (Book.pair 530800 (okPart530754 o pay) (okPart530800 o pay))) (Book.pair 530878 (Book.pair 530845 (okPart530816 o pay) (okPart530845 o pay)) (Book.pair 530918 (okPart530878 o pay) (okPart530918 o pay)))))

end MelissenBridge.Graphs.C9
