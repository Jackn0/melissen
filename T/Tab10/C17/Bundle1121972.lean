import T.Tab10.C17.Page1121972
import T.Tab10.C17.Page1122041
import T.Tab10.C17.Page1122101
import T.Tab10.C17.Page1122155
import T.Tab10.C17.Page1122197
import T.Tab10.C17.Page1122226
import T.Tab10.C17.Page1122259

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub1121972 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub1121972.done (Solved 10 T B) :=
  (Book.pair 1122155 (Book.pair 1122041 (okPart1121972 o pay) (Book.pair 1122101 (okPart1122041 o pay) (okPart1122101 o pay))) (Book.pair 1122226 (Book.pair 1122197 (okPart1122155 o pay) (okPart1122197 o pay)) (Book.pair 1122259 (okPart1122226 o pay) (okPart1122259 o pay))))

end MelissenBridge.Graphs.C10
