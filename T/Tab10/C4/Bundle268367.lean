import T.Tab10.C4.Page268367
import T.Tab10.C4.Page268419
import T.Tab10.C4.Page268476
import T.Tab10.C4.Page268538
import T.Tab10.C4.Page268599
import T.Tab10.C4.Page268657
import T.Tab10.C4.Page268720
import T.Tab10.C4.Page268798
import T.Tab10.C4.Page268880
import T.Tab10.C4.Page268956
import T.Tab10.C4.Page269034
import T.Tab10.C4.Page269100
import T.Tab10.C4.Page269149
import T.Tab10.C4.Page269186
import T.Tab10.C4.Page269226
import T.Tab10.C4.Page269274

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub268367 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub268367.done (Solved 10 T B) :=
  (Book.pair 268880 (Book.pair 268599 (Book.pair 268476 (Book.pair 268419 (okPart268367 o pay) (okPart268419 o pay)) (Book.pair 268538 (okPart268476 o pay) (okPart268538 o pay))) (Book.pair 268720 (Book.pair 268657 (okPart268599 o pay) (okPart268657 o pay)) (Book.pair 268798 (okPart268720 o pay) (okPart268798 o pay)))) (Book.pair 269149 (Book.pair 269034 (Book.pair 268956 (okPart268880 o pay) (okPart268956 o pay)) (Book.pair 269100 (okPart269034 o pay) (okPart269100 o pay))) (Book.pair 269226 (Book.pair 269186 (okPart269149 o pay) (okPart269186 o pay)) (Book.pair 269274 (okPart269226 o pay) (okPart269274 o pay)))))

end MelissenBridge.Graphs.C10
