import T.Tab9.C5.Page328382
import T.Tab9.C5.Page328433
import T.Tab9.C5.Page328472
import T.Tab9.C5.Page328512
import T.Tab9.C5.Page328548
import T.Tab9.C5.Page328580
import T.Tab9.C5.Page328607
import T.Tab9.C5.Page328651
import T.Tab9.C5.Page328703
import T.Tab9.C5.Page328739
import T.Tab9.C5.Page328779
import T.Tab9.C5.Page328817
import T.Tab9.C5.Page328850
import T.Tab9.C5.Page328875
import T.Tab9.C5.Page328903
import T.Tab9.C5.Page328935

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub328382 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub328382.done (Solved 9 T B) :=
  (Book.pair 328703 (Book.pair 328548 (Book.pair 328472 (Book.pair 328433 (okPart328382 o pay) (okPart328433 o pay)) (Book.pair 328512 (okPart328472 o pay) (okPart328512 o pay))) (Book.pair 328607 (Book.pair 328580 (okPart328548 o pay) (okPart328580 o pay)) (Book.pair 328651 (okPart328607 o pay) (okPart328651 o pay)))) (Book.pair 328850 (Book.pair 328779 (Book.pair 328739 (okPart328703 o pay) (okPart328739 o pay)) (Book.pair 328817 (okPart328779 o pay) (okPart328817 o pay))) (Book.pair 328903 (Book.pair 328875 (okPart328850 o pay) (okPart328875 o pay)) (Book.pair 328935 (okPart328903 o pay) (okPart328935 o pay)))))

end MelissenBridge.Graphs.C9
