import T.Tab9.C1.Page80684
import T.Tab9.C1.Page80722
import T.Tab9.C1.Page80761
import T.Tab9.C1.Page80807
import T.Tab9.C1.Page80853
import T.Tab9.C1.Page80888
import T.Tab9.C1.Page80924
import T.Tab9.C1.Page80967
import T.Tab9.C1.Page81002
import T.Tab9.C1.Page81059
import T.Tab9.C1.Page81122
import T.Tab9.C1.Page81188
import T.Tab9.C1.Page81237
import T.Tab9.C1.Page81281
import T.Tab9.C1.Page81335
import T.Tab9.C1.Page81378

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub80684 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub80684.done (Solved 9 T B) :=
  (Book.pair 81002 (Book.pair 80853 (Book.pair 80761 (Book.pair 80722 (okPart80684 o pay) (okPart80722 o pay)) (Book.pair 80807 (okPart80761 o pay) (okPart80807 o pay))) (Book.pair 80924 (Book.pair 80888 (okPart80853 o pay) (okPart80888 o pay)) (Book.pair 80967 (okPart80924 o pay) (okPart80967 o pay)))) (Book.pair 81237 (Book.pair 81122 (Book.pair 81059 (okPart81002 o pay) (okPart81059 o pay)) (Book.pair 81188 (okPart81122 o pay) (okPart81188 o pay))) (Book.pair 81335 (Book.pair 81281 (okPart81237 o pay) (okPart81281 o pay)) (Book.pair 81378 (okPart81335 o pay) (okPart81378 o pay)))))

end MelissenBridge.Graphs.C9
