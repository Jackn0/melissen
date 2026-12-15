import T.Tab10.C2.Page135546
import T.Tab10.C2.Page135575
import T.Tab10.C2.Page135616
import T.Tab10.C2.Page135673
import T.Tab10.C2.Page135740
import T.Tab10.C2.Page135798
import T.Tab10.C2.Page135878
import T.Tab10.C2.Page135930
import T.Tab10.C2.Page135978
import T.Tab10.C2.Page136046
import T.Tab10.C2.Page136119
import T.Tab10.C2.Page136186
import T.Tab10.C2.Page136260
import T.Tab10.C2.Page136335
import T.Tab10.C2.Page136400
import T.Tab10.C2.Page136467

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub135546 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub135546.done (Solved 10 T B) :=
  (Book.pair 135978 (Book.pair 135740 (Book.pair 135616 (Book.pair 135575 (okPart135546 o pay) (okPart135575 o pay)) (Book.pair 135673 (okPart135616 o pay) (okPart135673 o pay))) (Book.pair 135878 (Book.pair 135798 (okPart135740 o pay) (okPart135798 o pay)) (Book.pair 135930 (okPart135878 o pay) (okPart135930 o pay)))) (Book.pair 136260 (Book.pair 136119 (Book.pair 136046 (okPart135978 o pay) (okPart136046 o pay)) (Book.pair 136186 (okPart136119 o pay) (okPart136186 o pay))) (Book.pair 136400 (Book.pair 136335 (okPart136260 o pay) (okPart136335 o pay)) (Book.pair 136467 (okPart136400 o pay) (okPart136467 o pay)))))

end MelissenBridge.Graphs.C10
