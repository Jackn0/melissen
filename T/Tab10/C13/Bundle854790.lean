import T.Tab10.C13.Page854790
import T.Tab10.C13.Page854840
import T.Tab10.C13.Page854900
import T.Tab10.C13.Page854944
import T.Tab10.C13.Page855002
import T.Tab10.C13.Page855065
import T.Tab10.C13.Page855110
import T.Tab10.C13.Page855156
import T.Tab10.C13.Page855217
import T.Tab10.C13.Page855263
import T.Tab10.C13.Page855302
import T.Tab10.C13.Page855337
import T.Tab10.C13.Page855384
import T.Tab10.C13.Page855452
import T.Tab10.C13.Page855477
import T.Tab10.C13.Page855517

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub854790 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub854790.done (Solved 10 T B) :=
  (Book.pair 855217 (Book.pair 855002 (Book.pair 854900 (Book.pair 854840 (okPart854790 o pay) (okPart854840 o pay)) (Book.pair 854944 (okPart854900 o pay) (okPart854944 o pay))) (Book.pair 855110 (Book.pair 855065 (okPart855002 o pay) (okPart855065 o pay)) (Book.pair 855156 (okPart855110 o pay) (okPart855156 o pay)))) (Book.pair 855384 (Book.pair 855302 (Book.pair 855263 (okPart855217 o pay) (okPart855263 o pay)) (Book.pair 855337 (okPart855302 o pay) (okPart855337 o pay))) (Book.pair 855477 (Book.pair 855452 (okPart855384 o pay) (okPart855452 o pay)) (Book.pair 855517 (okPart855477 o pay) (okPart855517 o pay)))))

end MelissenBridge.Graphs.C10
