import T.Tab9.C1.Page82041
import T.Tab9.C1.Page82095
import T.Tab9.C1.Page82155
import T.Tab9.C1.Page82209
import T.Tab9.C1.Page82260
import T.Tab9.C1.Page82296
import T.Tab9.C1.Page82332
import T.Tab9.C1.Page82371
import T.Tab9.C1.Page82402
import T.Tab9.C1.Page82438
import T.Tab9.C1.Page82475
import T.Tab9.C1.Page82505
import T.Tab9.C1.Page82532
import T.Tab9.C1.Page82537
import T.Tab9.C1.Page82547
import T.Tab9.C1.Page82582

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub82041 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub82041.done (Solved 9 T B) :=
  (Book.pair 82402 (Book.pair 82260 (Book.pair 82155 (Book.pair 82095 (okPart82041 o pay) (okPart82095 o pay)) (Book.pair 82209 (okPart82155 o pay) (okPart82209 o pay))) (Book.pair 82332 (Book.pair 82296 (okPart82260 o pay) (okPart82296 o pay)) (Book.pair 82371 (okPart82332 o pay) (okPart82371 o pay)))) (Book.pair 82532 (Book.pair 82475 (Book.pair 82438 (okPart82402 o pay) (okPart82438 o pay)) (Book.pair 82505 (okPart82475 o pay) (okPart82505 o pay))) (Book.pair 82547 (Book.pair 82537 (okPart82532 o pay) (okPart82537 o pay)) (Book.pair 82582 (okPart82547 o pay) (okPart82582 o pay)))))

end MelissenBridge.Graphs.C9
