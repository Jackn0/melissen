import T.Tab10.C8.Page530524
import T.Tab10.C8.Page530557
import T.Tab10.C8.Page530605
import T.Tab10.C8.Page530635
import T.Tab10.C8.Page530667
import T.Tab10.C8.Page530693
import T.Tab10.C8.Page530719
import T.Tab10.C8.Page530758
import T.Tab10.C8.Page530799
import T.Tab10.C8.Page530844
import T.Tab10.C8.Page530900
import T.Tab10.C8.Page530953
import T.Tab10.C8.Page531001
import T.Tab10.C8.Page531038
import T.Tab10.C8.Page531090
import T.Tab10.C8.Page531144

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub530524 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub530524.done (Solved 10 T B) :=
  (Book.pair 530799 (Book.pair 530667 (Book.pair 530605 (Book.pair 530557 (okPart530524 o pay) (okPart530557 o pay)) (Book.pair 530635 (okPart530605 o pay) (okPart530635 o pay))) (Book.pair 530719 (Book.pair 530693 (okPart530667 o pay) (okPart530693 o pay)) (Book.pair 530758 (okPart530719 o pay) (okPart530758 o pay)))) (Book.pair 531001 (Book.pair 530900 (Book.pair 530844 (okPart530799 o pay) (okPart530844 o pay)) (Book.pair 530953 (okPart530900 o pay) (okPart530953 o pay))) (Book.pair 531090 (Book.pair 531038 (okPart531001 o pay) (okPart531038 o pay)) (Book.pair 531144 (okPart531090 o pay) (okPart531144 o pay)))))

end MelissenBridge.Graphs.C10
