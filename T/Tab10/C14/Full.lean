import T.Tab10.C14.Book
import T.Tab10.C14.Bundle917504
import T.Tab10.C14.Bundle918147
import T.Tab10.C14.Bundle918987
import T.Tab10.C14.Bundle919698
import T.Tab10.C14.Bundle920522
import T.Tab10.C14.Bundle921322
import T.Tab10.C14.Bundle922016
import T.Tab10.C14.Bundle922845
import T.Tab10.C14.Bundle923621
import T.Tab10.C14.Bundle924406
import T.Tab10.C14.Bundle925133
import T.Tab10.C14.Bundle925945
import T.Tab10.C14.Bundle926653

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter14 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : chapter14.done (Solved 10 T B) :=
  (Book.pair 922016 (Book.pair 919698 (Book.pair 918147 (okSub917504 o pay) (Book.pair 918987 (okSub918147 o pay) (okSub918987 o pay))) (Book.pair 920522 (okSub919698 o pay) (Book.pair 921322 (okSub920522 o pay) (okSub921322 o pay)))) (Book.pair 924406 (Book.pair 922845 (okSub922016 o pay) (Book.pair 923621 (okSub922845 o pay) (okSub923621 o pay))) (Book.pair 925945 (Book.pair 925133 (okSub924406 o pay) (okSub925133 o pay)) (Book.pair 926653 (okSub925945 o pay) (okSub926653 o pay)))))

end MelissenBridge.Graphs.C10
