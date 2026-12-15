import T.Tab9.C3.Page201551
import T.Tab9.C3.Page201605
import T.Tab9.C3.Page201648
import T.Tab9.C3.Page201700
import T.Tab9.C3.Page201760
import T.Tab9.C3.Page201803
import T.Tab9.C3.Page201845
import T.Tab9.C3.Page201889
import T.Tab9.C3.Page201945
import T.Tab9.C3.Page201991
import T.Tab9.C3.Page202031
import T.Tab9.C3.Page202075
import T.Tab9.C3.Page202115
import T.Tab9.C3.Page202153
import T.Tab9.C3.Page202191
import T.Tab9.C3.Page202228

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub201551 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub201551.done (Solved 9 T B) :=
  (Book.pair 201945 (Book.pair 201760 (Book.pair 201648 (Book.pair 201605 (okPart201551 o pay) (okPart201605 o pay)) (Book.pair 201700 (okPart201648 o pay) (okPart201700 o pay))) (Book.pair 201845 (Book.pair 201803 (okPart201760 o pay) (okPart201803 o pay)) (Book.pair 201889 (okPart201845 o pay) (okPart201889 o pay)))) (Book.pair 202115 (Book.pair 202031 (Book.pair 201991 (okPart201945 o pay) (okPart201991 o pay)) (Book.pair 202075 (okPart202031 o pay) (okPart202075 o pay))) (Book.pair 202191 (Book.pair 202153 (okPart202115 o pay) (okPart202153 o pay)) (Book.pair 202228 (okPart202191 o pay) (okPart202228 o pay)))))

end MelissenBridge.Graphs.C9
