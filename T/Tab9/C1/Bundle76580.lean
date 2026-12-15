import T.Tab9.C1.Page76580
import T.Tab9.C1.Page76612
import T.Tab9.C1.Page76637
import T.Tab9.C1.Page76668
import T.Tab9.C1.Page76703
import T.Tab9.C1.Page76736
import T.Tab9.C1.Page76782
import T.Tab9.C1.Page76819
import T.Tab9.C1.Page76866
import T.Tab9.C1.Page76911
import T.Tab9.C1.Page76954
import T.Tab9.C1.Page76985
import T.Tab9.C1.Page77020
import T.Tab9.C1.Page77061
import T.Tab9.C1.Page77097
import T.Tab9.C1.Page77127

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub76580 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub76580.done (Solved 9 T B) :=
  (Book.pair 76866 (Book.pair 76703 (Book.pair 76637 (Book.pair 76612 (okPart76580 o pay) (okPart76612 o pay)) (Book.pair 76668 (okPart76637 o pay) (okPart76668 o pay))) (Book.pair 76782 (Book.pair 76736 (okPart76703 o pay) (okPart76736 o pay)) (Book.pair 76819 (okPart76782 o pay) (okPart76819 o pay)))) (Book.pair 77020 (Book.pair 76954 (Book.pair 76911 (okPart76866 o pay) (okPart76911 o pay)) (Book.pair 76985 (okPart76954 o pay) (okPart76985 o pay))) (Book.pair 77097 (Book.pair 77061 (okPart77020 o pay) (okPart77061 o pay)) (Book.pair 77127 (okPart77097 o pay) (okPart77127 o pay)))))

end MelissenBridge.Graphs.C9
