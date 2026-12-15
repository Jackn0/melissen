import T.Tab10.C12.Book
import T.Tab10.C12.Bundle786432
import T.Tab10.C12.Bundle787216
import T.Tab10.C12.Bundle787933
import T.Tab10.C12.Bundle788623
import T.Tab10.C12.Bundle789388
import T.Tab10.C12.Bundle789932
import T.Tab10.C12.Bundle790679
import T.Tab10.C12.Bundle791430
import T.Tab10.C12.Bundle792101
import T.Tab10.C12.Bundle792893
import T.Tab10.C12.Bundle793746
import T.Tab10.C12.Bundle794722
import T.Tab10.C12.Bundle795506
import T.Tab10.C12.Bundle796153

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter12 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : chapter12.done (Solved 10 T B) :=
  (Book.pair 791430 (Book.pair 788623 (Book.pair 787216 (okSub786432 o pay) (Book.pair 787933 (okSub787216 o pay) (okSub787933 o pay))) (Book.pair 789932 (Book.pair 789388 (okSub788623 o pay) (okSub789388 o pay)) (Book.pair 790679 (okSub789932 o pay) (okSub790679 o pay)))) (Book.pair 793746 (Book.pair 792101 (okSub791430 o pay) (Book.pair 792893 (okSub792101 o pay) (okSub792893 o pay))) (Book.pair 795506 (Book.pair 794722 (okSub793746 o pay) (okSub794722 o pay)) (Book.pair 796153 (okSub795506 o pay) (okSub796153 o pay)))))

end MelissenBridge.Graphs.C10
