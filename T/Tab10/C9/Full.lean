import T.Tab10.C9.Book
import T.Tab10.C9.Bundle589824
import T.Tab10.C9.Bundle590646
import T.Tab10.C9.Bundle591395
import T.Tab10.C9.Bundle592218
import T.Tab10.C9.Bundle592950
import T.Tab10.C9.Bundle593653
import T.Tab10.C9.Bundle594322
import T.Tab10.C9.Bundle595038
import T.Tab10.C9.Bundle595916
import T.Tab10.C9.Bundle596812
import T.Tab10.C9.Bundle597570
import T.Tab10.C9.Bundle598447
import T.Tab10.C9.Bundle599237
import T.Tab10.C9.Bundle600132
import T.Tab10.C9.Bundle600831
import T.Tab10.C9.Bundle601669

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter9 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : chapter9.done (Solved 10 T B) :=
  (Book.pair 595916 (Book.pair 592950 (Book.pair 591395 (Book.pair 590646 (okSub589824 o pay) (okSub590646 o pay)) (Book.pair 592218 (okSub591395 o pay) (okSub592218 o pay))) (Book.pair 594322 (Book.pair 593653 (okSub592950 o pay) (okSub593653 o pay)) (Book.pair 595038 (okSub594322 o pay) (okSub595038 o pay)))) (Book.pair 599237 (Book.pair 597570 (Book.pair 596812 (okSub595916 o pay) (okSub596812 o pay)) (Book.pair 598447 (okSub597570 o pay) (okSub598447 o pay))) (Book.pair 600831 (Book.pair 600132 (okSub599237 o pay) (okSub600132 o pay)) (Book.pair 601669 (okSub600831 o pay) (okSub601669 o pay)))))

end MelissenBridge.Graphs.C10
