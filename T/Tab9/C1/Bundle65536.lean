import T.Tab9.C1.Page65536
import T.Tab9.C1.Page65573
import T.Tab9.C1.Page65612
import T.Tab9.C1.Page65649
import T.Tab9.C1.Page65695
import T.Tab9.C1.Page65741
import T.Tab9.C1.Page65771
import T.Tab9.C1.Page65807
import T.Tab9.C1.Page65847
import T.Tab9.C1.Page65883
import T.Tab9.C1.Page65934
import T.Tab9.C1.Page65998
import T.Tab9.C1.Page66047
import T.Tab9.C1.Page66088
import T.Tab9.C1.Page66133
import T.Tab9.C1.Page66182

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub65536 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub65536.done (Solved 9 T B) :=
  (Book.pair 65847 (Book.pair 65695 (Book.pair 65612 (Book.pair 65573 (okPart65536 o pay) (okPart65573 o pay)) (Book.pair 65649 (okPart65612 o pay) (okPart65649 o pay))) (Book.pair 65771 (Book.pair 65741 (okPart65695 o pay) (okPart65741 o pay)) (Book.pair 65807 (okPart65771 o pay) (okPart65807 o pay)))) (Book.pair 66047 (Book.pair 65934 (Book.pair 65883 (okPart65847 o pay) (okPart65883 o pay)) (Book.pair 65998 (okPart65934 o pay) (okPart65998 o pay))) (Book.pair 66133 (Book.pair 66088 (okPart66047 o pay) (okPart66088 o pay)) (Book.pair 66182 (okPart66133 o pay) (okPart66182 o pay)))))

end MelissenBridge.Graphs.C9
