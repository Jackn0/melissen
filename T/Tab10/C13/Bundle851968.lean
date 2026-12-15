import T.Tab10.C13.Page851968
import T.Tab10.C13.Page852020
import T.Tab10.C13.Page852070
import T.Tab10.C13.Page852110
import T.Tab10.C13.Page852171
import T.Tab10.C13.Page852228
import T.Tab10.C13.Page852280
import T.Tab10.C13.Page852321
import T.Tab10.C13.Page852371
import T.Tab10.C13.Page852425
import T.Tab10.C13.Page852471
import T.Tab10.C13.Page852516
import T.Tab10.C13.Page852568
import T.Tab10.C13.Page852617
import T.Tab10.C13.Page852665
import T.Tab10.C13.Page852717

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub851968 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub851968.done (Solved 10 T B) :=
  (Book.pair 852371 (Book.pair 852171 (Book.pair 852070 (Book.pair 852020 (okPart851968 o pay) (okPart852020 o pay)) (Book.pair 852110 (okPart852070 o pay) (okPart852110 o pay))) (Book.pair 852280 (Book.pair 852228 (okPart852171 o pay) (okPart852228 o pay)) (Book.pair 852321 (okPart852280 o pay) (okPart852321 o pay)))) (Book.pair 852568 (Book.pair 852471 (Book.pair 852425 (okPart852371 o pay) (okPart852425 o pay)) (Book.pair 852516 (okPart852471 o pay) (okPart852516 o pay))) (Book.pair 852665 (Book.pair 852617 (okPart852568 o pay) (okPart852617 o pay)) (Book.pair 852717 (okPart852665 o pay) (okPart852717 o pay)))))

end MelissenBridge.Graphs.C10
