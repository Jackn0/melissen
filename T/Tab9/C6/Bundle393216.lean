import T.Tab9.C6.Page393216
import T.Tab9.C6.Page393251
import T.Tab9.C6.Page393300
import T.Tab9.C6.Page393332
import T.Tab9.C6.Page393372
import T.Tab9.C6.Page393417
import T.Tab9.C6.Page393475
import T.Tab9.C6.Page393533
import T.Tab9.C6.Page393572
import T.Tab9.C6.Page393604
import T.Tab9.C6.Page393632
import T.Tab9.C6.Page393661
import T.Tab9.C6.Page393692
import T.Tab9.C6.Page393724
import T.Tab9.C6.Page393757
import T.Tab9.C6.Page393792

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub393216 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub393216.done (Solved 9 T B) :=
  (Book.pair 393572 (Book.pair 393372 (Book.pair 393300 (Book.pair 393251 (okPart393216 o pay) (okPart393251 o pay)) (Book.pair 393332 (okPart393300 o pay) (okPart393332 o pay))) (Book.pair 393475 (Book.pair 393417 (okPart393372 o pay) (okPart393417 o pay)) (Book.pair 393533 (okPart393475 o pay) (okPart393533 o pay)))) (Book.pair 393692 (Book.pair 393632 (Book.pair 393604 (okPart393572 o pay) (okPart393604 o pay)) (Book.pair 393661 (okPart393632 o pay) (okPart393661 o pay))) (Book.pair 393757 (Book.pair 393724 (okPart393692 o pay) (okPart393724 o pay)) (Book.pair 393792 (okPart393757 o pay) (okPart393792 o pay)))))

end MelissenBridge.Graphs.C9
