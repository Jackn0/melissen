import T.Tab10.C6.Page401854
import T.Tab10.C6.Page401902
import T.Tab10.C6.Page401949
import T.Tab10.C6.Page401998
import T.Tab10.C6.Page402049
import T.Tab10.C6.Page402097
import T.Tab10.C6.Page402143
import T.Tab10.C6.Page402194
import T.Tab10.C6.Page402261
import T.Tab10.C6.Page402314

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub401854 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub401854.done (Solved 10 T B) :=
  (Book.pair 402097 (Book.pair 401949 (Book.pair 401902 (okPart401854 o pay) (okPart401902 o pay)) (Book.pair 401998 (okPart401949 o pay) (Book.pair 402049 (okPart401998 o pay) (okPart402049 o pay)))) (Book.pair 402194 (Book.pair 402143 (okPart402097 o pay) (okPart402143 o pay)) (Book.pair 402261 (okPart402194 o pay) (Book.pair 402314 (okPart402261 o pay) (okPart402314 o pay)))))

end MelissenBridge.Graphs.C10
