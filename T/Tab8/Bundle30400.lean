import T.Tab8.Page30400
import T.Tab8.Page30440
import T.Tab8.Page30480
import T.Tab8.Page30520
import T.Tab8.Page30560
import T.Tab8.Page30600
import T.Tab8.Page30640
import T.Tab8.Page30680
import T.Tab8.Page30720
import T.Tab8.Page30760
import T.Tab8.Page30800
import T.Tab8.Page30840
import T.Tab8.Page30880
import T.Tab8.Page30920
import T.Tab8.Page30960
import T.Tab8.Page31000
import T.Tab8.Page31040
import T.Tab8.Page31080
import T.Tab8.Page31120
import T.Tab8.Page31160

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub30400 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub30400.done (Solved 8 T B) :=
  (Book.pair 30800 (Book.pair 30600 (Book.pair 30480 (Book.pair 30440 (okPart30400 o pay) (okPart30440 o pay)) (Book.pair 30520 (okPart30480 o pay) (Book.pair 30560 (okPart30520 o pay) (okPart30560 o pay)))) (Book.pair 30680 (Book.pair 30640 (okPart30600 o pay) (okPart30640 o pay)) (Book.pair 30720 (okPart30680 o pay) (Book.pair 30760 (okPart30720 o pay) (okPart30760 o pay))))) (Book.pair 31000 (Book.pair 30880 (Book.pair 30840 (okPart30800 o pay) (okPart30840 o pay)) (Book.pair 30920 (okPart30880 o pay) (Book.pair 30960 (okPart30920 o pay) (okPart30960 o pay)))) (Book.pair 31080 (Book.pair 31040 (okPart31000 o pay) (okPart31040 o pay)) (Book.pair 31120 (okPart31080 o pay) (Book.pair 31160 (okPart31120 o pay) (okPart31160 o pay))))))

end MelissenBridge.Graphs.C8
