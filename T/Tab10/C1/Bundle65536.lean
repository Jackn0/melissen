import T.Tab10.C1.Page65536
import T.Tab10.C1.Page65605
import T.Tab10.C1.Page65640
import T.Tab10.C1.Page65689
import T.Tab10.C1.Page65744
import T.Tab10.C1.Page65793
import T.Tab10.C1.Page65831
import T.Tab10.C1.Page65878
import T.Tab10.C1.Page65936
import T.Tab10.C1.Page65995
import T.Tab10.C1.Page66053
import T.Tab10.C1.Page66116
import T.Tab10.C1.Page66171
import T.Tab10.C1.Page66225
import T.Tab10.C1.Page66277
import T.Tab10.C1.Page66330

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub65536 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub65536.done (Solved 10 T B) :=
  (Book.pair 65936 (Book.pair 65744 (Book.pair 65640 (Book.pair 65605 (okPart65536 o pay) (okPart65605 o pay)) (Book.pair 65689 (okPart65640 o pay) (okPart65689 o pay))) (Book.pair 65831 (Book.pair 65793 (okPart65744 o pay) (okPart65793 o pay)) (Book.pair 65878 (okPart65831 o pay) (okPart65878 o pay)))) (Book.pair 66171 (Book.pair 66053 (Book.pair 65995 (okPart65936 o pay) (okPart65995 o pay)) (Book.pair 66116 (okPart66053 o pay) (okPart66116 o pay))) (Book.pair 66277 (Book.pair 66225 (okPart66171 o pay) (okPart66225 o pay)) (Book.pair 66330 (okPart66277 o pay) (okPart66330 o pay)))))

end MelissenBridge.Graphs.C10
