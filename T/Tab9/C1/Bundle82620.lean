import T.Tab9.C1.Page82620
import T.Tab9.C1.Page82657
import T.Tab9.C1.Page82695
import T.Tab9.C1.Page82745
import T.Tab9.C1.Page82791
import T.Tab9.C1.Page82832
import T.Tab9.C1.Page82879
import T.Tab9.C1.Page82918
import T.Tab9.C1.Page82955
import T.Tab9.C1.Page82989
import T.Tab9.C1.Page83037
import T.Tab9.C1.Page83085
import T.Tab9.C1.Page83132
import T.Tab9.C1.Page83179
import T.Tab9.C1.Page83230
import T.Tab9.C1.Page83280

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub82620 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub82620.done (Solved 9 T B) :=
  (Book.pair 82955 (Book.pair 82791 (Book.pair 82695 (Book.pair 82657 (okPart82620 o pay) (okPart82657 o pay)) (Book.pair 82745 (okPart82695 o pay) (okPart82745 o pay))) (Book.pair 82879 (Book.pair 82832 (okPart82791 o pay) (okPart82832 o pay)) (Book.pair 82918 (okPart82879 o pay) (okPart82918 o pay)))) (Book.pair 83132 (Book.pair 83037 (Book.pair 82989 (okPart82955 o pay) (okPart82989 o pay)) (Book.pair 83085 (okPart83037 o pay) (okPart83085 o pay))) (Book.pair 83230 (Book.pair 83179 (okPart83132 o pay) (okPart83179 o pay)) (Book.pair 83280 (okPart83230 o pay) (okPart83280 o pay)))))

end MelissenBridge.Graphs.C9
