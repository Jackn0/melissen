import T.Tab10.C10.Page662461
import T.Tab10.C10.Page662500
import T.Tab10.C10.Page662544
import T.Tab10.C10.Page662593
import T.Tab10.C10.Page662627
import T.Tab10.C10.Page662659
import T.Tab10.C10.Page662690
import T.Tab10.C10.Page662729
import T.Tab10.C10.Page662783
import T.Tab10.C10.Page662827
import T.Tab10.C10.Page662857
import T.Tab10.C10.Page662884
import T.Tab10.C10.Page662908
import T.Tab10.C10.Page662941
import T.Tab10.C10.Page662978
import T.Tab10.C10.Page663054

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub662461 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub662461.done (Solved 10 T B) :=
  (Book.pair 662783 (Book.pair 662627 (Book.pair 662544 (Book.pair 662500 (okPart662461 o pay) (okPart662500 o pay)) (Book.pair 662593 (okPart662544 o pay) (okPart662593 o pay))) (Book.pair 662690 (Book.pair 662659 (okPart662627 o pay) (okPart662659 o pay)) (Book.pair 662729 (okPart662690 o pay) (okPart662729 o pay)))) (Book.pair 662908 (Book.pair 662857 (Book.pair 662827 (okPart662783 o pay) (okPart662827 o pay)) (Book.pair 662884 (okPart662857 o pay) (okPart662884 o pay))) (Book.pair 662978 (Book.pair 662941 (okPart662908 o pay) (okPart662941 o pay)) (Book.pair 663054 (okPart662978 o pay) (okPart663054 o pay)))))

end MelissenBridge.Graphs.C10
