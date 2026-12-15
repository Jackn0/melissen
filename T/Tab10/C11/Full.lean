import T.Tab10.C11.Book
import T.Tab10.C11.Bundle720896
import T.Tab10.C11.Bundle721599
import T.Tab10.C11.Bundle722242
import T.Tab10.C11.Bundle722958
import T.Tab10.C11.Bundle723762
import T.Tab10.C11.Bundle724540
import T.Tab10.C11.Bundle725356
import T.Tab10.C11.Bundle726129
import T.Tab10.C11.Bundle726957
import T.Tab10.C11.Bundle727789
import T.Tab10.C11.Bundle728594
import T.Tab10.C11.Bundle729406
import T.Tab10.C11.Bundle730231

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter11 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : chapter11.done (Solved 10 T B) :=
  (Book.pair 725356 (Book.pair 722958 (Book.pair 721599 (okSub720896 o pay) (Book.pair 722242 (okSub721599 o pay) (okSub722242 o pay))) (Book.pair 723762 (okSub722958 o pay) (Book.pair 724540 (okSub723762 o pay) (okSub724540 o pay)))) (Book.pair 727789 (Book.pair 726129 (okSub725356 o pay) (Book.pair 726957 (okSub726129 o pay) (okSub726957 o pay))) (Book.pair 729406 (Book.pair 728594 (okSub727789 o pay) (okSub728594 o pay)) (Book.pair 730231 (okSub729406 o pay) (okSub730231 o pay)))))

end MelissenBridge.Graphs.C10
