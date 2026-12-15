import T.Tab9.C3.Page196608
import T.Tab9.C3.Page196650
import T.Tab9.C3.Page196689
import T.Tab9.C3.Page196725
import T.Tab9.C3.Page196758
import T.Tab9.C3.Page196797
import T.Tab9.C3.Page196843
import T.Tab9.C3.Page196903
import T.Tab9.C3.Page196946
import T.Tab9.C3.Page196979
import T.Tab9.C3.Page197029
import T.Tab9.C3.Page197078
import T.Tab9.C3.Page197119
import T.Tab9.C3.Page197160
import T.Tab9.C3.Page197195
import T.Tab9.C3.Page197240

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub196608 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub196608.done (Solved 9 T B) :=
  (Book.pair 196946 (Book.pair 196758 (Book.pair 196689 (Book.pair 196650 (okPart196608 o pay) (okPart196650 o pay)) (Book.pair 196725 (okPart196689 o pay) (okPart196725 o pay))) (Book.pair 196843 (Book.pair 196797 (okPart196758 o pay) (okPart196797 o pay)) (Book.pair 196903 (okPart196843 o pay) (okPart196903 o pay)))) (Book.pair 197119 (Book.pair 197029 (Book.pair 196979 (okPart196946 o pay) (okPart196979 o pay)) (Book.pair 197078 (okPart197029 o pay) (okPart197078 o pay))) (Book.pair 197195 (Book.pair 197160 (okPart197119 o pay) (okPart197160 o pay)) (Book.pair 197240 (okPart197195 o pay) (okPart197240 o pay)))))

end MelissenBridge.Graphs.C9
