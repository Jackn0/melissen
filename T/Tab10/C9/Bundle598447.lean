import T.Tab10.C9.Page598447
import T.Tab10.C9.Page598484
import T.Tab10.C9.Page598523
import T.Tab10.C9.Page598562
import T.Tab10.C9.Page598608
import T.Tab10.C9.Page598664
import T.Tab10.C9.Page598713
import T.Tab10.C9.Page598785
import T.Tab10.C9.Page598842
import T.Tab10.C9.Page598902
import T.Tab10.C9.Page598957
import T.Tab10.C9.Page598995
import T.Tab10.C9.Page599033
import T.Tab10.C9.Page599070
import T.Tab10.C9.Page599118
import T.Tab10.C9.Page599173

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub598447 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub598447.done (Solved 10 T B) :=
  (Book.pair 598842 (Book.pair 598608 (Book.pair 598523 (Book.pair 598484 (okPart598447 o pay) (okPart598484 o pay)) (Book.pair 598562 (okPart598523 o pay) (okPart598562 o pay))) (Book.pair 598713 (Book.pair 598664 (okPart598608 o pay) (okPart598664 o pay)) (Book.pair 598785 (okPart598713 o pay) (okPart598785 o pay)))) (Book.pair 599033 (Book.pair 598957 (Book.pair 598902 (okPart598842 o pay) (okPart598902 o pay)) (Book.pair 598995 (okPart598957 o pay) (okPart598995 o pay))) (Book.pair 599118 (Book.pair 599070 (okPart599033 o pay) (okPart599070 o pay)) (Book.pair 599173 (okPart599118 o pay) (okPart599173 o pay)))))

end MelissenBridge.Graphs.C10
