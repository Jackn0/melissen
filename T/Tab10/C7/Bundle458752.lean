import T.Tab10.C7.Page458752
import T.Tab10.C7.Page458796
import T.Tab10.C7.Page458851
import T.Tab10.C7.Page458905
import T.Tab10.C7.Page458947
import T.Tab10.C7.Page458995
import T.Tab10.C7.Page459040
import T.Tab10.C7.Page459086
import T.Tab10.C7.Page459123
import T.Tab10.C7.Page459182
import T.Tab10.C7.Page459232
import T.Tab10.C7.Page459275
import T.Tab10.C7.Page459331
import T.Tab10.C7.Page459373
import T.Tab10.C7.Page459417
import T.Tab10.C7.Page459471

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub458752 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub458752.done (Solved 10 T B) :=
  (Book.pair 459123 (Book.pair 458947 (Book.pair 458851 (Book.pair 458796 (okPart458752 o pay) (okPart458796 o pay)) (Book.pair 458905 (okPart458851 o pay) (okPart458905 o pay))) (Book.pair 459040 (Book.pair 458995 (okPart458947 o pay) (okPart458995 o pay)) (Book.pair 459086 (okPart459040 o pay) (okPart459086 o pay)))) (Book.pair 459331 (Book.pair 459232 (Book.pair 459182 (okPart459123 o pay) (okPart459182 o pay)) (Book.pair 459275 (okPart459232 o pay) (okPart459275 o pay))) (Book.pair 459417 (Book.pair 459373 (okPart459331 o pay) (okPart459373 o pay)) (Book.pair 459471 (okPart459417 o pay) (okPart459471 o pay)))))

end MelissenBridge.Graphs.C10
