import T.Tab10.C14.Page925133
import T.Tab10.C14.Page925162
import T.Tab10.C14.Page925193
import T.Tab10.C14.Page925218
import T.Tab10.C14.Page925246
import T.Tab10.C14.Page925288
import T.Tab10.C14.Page925353
import T.Tab10.C14.Page925420
import T.Tab10.C14.Page925474
import T.Tab10.C14.Page925570
import T.Tab10.C14.Page925666
import T.Tab10.C14.Page925706
import T.Tab10.C14.Page925756
import T.Tab10.C14.Page925801
import T.Tab10.C14.Page925845
import T.Tab10.C14.Page925898

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub925133 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub925133.done (Solved 10 T B) :=
  (Book.pair 925474 (Book.pair 925246 (Book.pair 925193 (Book.pair 925162 (okPart925133 o pay) (okPart925162 o pay)) (Book.pair 925218 (okPart925193 o pay) (okPart925218 o pay))) (Book.pair 925353 (Book.pair 925288 (okPart925246 o pay) (okPart925288 o pay)) (Book.pair 925420 (okPart925353 o pay) (okPart925420 o pay)))) (Book.pair 925756 (Book.pair 925666 (Book.pair 925570 (okPart925474 o pay) (okPart925570 o pay)) (Book.pair 925706 (okPart925666 o pay) (okPart925706 o pay))) (Book.pair 925845 (Book.pair 925801 (okPart925756 o pay) (okPart925801 o pay)) (Book.pair 925898 (okPart925845 o pay) (okPart925898 o pay)))))

end MelissenBridge.Graphs.C10
