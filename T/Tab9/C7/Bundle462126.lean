import T.Tab9.C7.Page462126
import T.Tab9.C7.Page462166
import T.Tab9.C7.Page462212
import T.Tab9.C7.Page462271
import T.Tab9.C7.Page462324
import T.Tab9.C7.Page462379
import T.Tab9.C7.Page462429
import T.Tab9.C7.Page462466
import T.Tab9.C7.Page462519
import T.Tab9.C7.Page462569
import T.Tab9.C7.Page462607
import T.Tab9.C7.Page462650
import T.Tab9.C7.Page462698
import T.Tab9.C7.Page462747
import T.Tab9.C7.Page462793
import T.Tab9.C7.Page462833

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub462126 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub462126.done (Solved 9 T B) :=
  (Book.pair 462519 (Book.pair 462324 (Book.pair 462212 (Book.pair 462166 (okPart462126 o pay) (okPart462166 o pay)) (Book.pair 462271 (okPart462212 o pay) (okPart462271 o pay))) (Book.pair 462429 (Book.pair 462379 (okPart462324 o pay) (okPart462379 o pay)) (Book.pair 462466 (okPart462429 o pay) (okPart462466 o pay)))) (Book.pair 462698 (Book.pair 462607 (Book.pair 462569 (okPart462519 o pay) (okPart462569 o pay)) (Book.pair 462650 (okPart462607 o pay) (okPart462650 o pay))) (Book.pair 462793 (Book.pair 462747 (okPart462698 o pay) (okPart462747 o pay)) (Book.pair 462833 (okPart462793 o pay) (okPart462833 o pay)))))

end MelissenBridge.Graphs.C9
