import T.Tab10.C2.Page137576
import T.Tab10.C2.Page137633
import T.Tab10.C2.Page137684
import T.Tab10.C2.Page137735
import T.Tab10.C2.Page137788
import T.Tab10.C2.Page137856
import T.Tab10.C2.Page137909
import T.Tab10.C2.Page137938
import T.Tab10.C2.Page137978
import T.Tab10.C2.Page138012
import T.Tab10.C2.Page138043
import T.Tab10.C2.Page138057
import T.Tab10.C2.Page138099
import T.Tab10.C2.Page138140
import T.Tab10.C2.Page138199
import T.Tab10.C2.Page138270

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub137576 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub137576.done (Solved 10 T B) :=
  (Book.pair 137978 (Book.pair 137788 (Book.pair 137684 (Book.pair 137633 (okPart137576 o pay) (okPart137633 o pay)) (Book.pair 137735 (okPart137684 o pay) (okPart137735 o pay))) (Book.pair 137909 (Book.pair 137856 (okPart137788 o pay) (okPart137856 o pay)) (Book.pair 137938 (okPart137909 o pay) (okPart137938 o pay)))) (Book.pair 138099 (Book.pair 138043 (Book.pair 138012 (okPart137978 o pay) (okPart138012 o pay)) (Book.pair 138057 (okPart138043 o pay) (okPart138057 o pay))) (Book.pair 138199 (Book.pair 138140 (okPart138099 o pay) (okPart138140 o pay)) (Book.pair 138270 (okPart138199 o pay) (okPart138270 o pay)))))

end MelissenBridge.Graphs.C10
