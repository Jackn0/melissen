import T.Tab10.C6.Page401194
import T.Tab10.C6.Page401243
import T.Tab10.C6.Page401288
import T.Tab10.C6.Page401325
import T.Tab10.C6.Page401366
import T.Tab10.C6.Page401406
import T.Tab10.C6.Page401451
import T.Tab10.C6.Page401505
import T.Tab10.C6.Page401551
import T.Tab10.C6.Page401605
import T.Tab10.C6.Page401640
import T.Tab10.C6.Page401674
import T.Tab10.C6.Page401729
import T.Tab10.C6.Page401748
import T.Tab10.C6.Page401770
import T.Tab10.C6.Page401805

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub401194 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub401194.done (Solved 10 T B) :=
  (Book.pair 401551 (Book.pair 401366 (Book.pair 401288 (Book.pair 401243 (okPart401194 o pay) (okPart401243 o pay)) (Book.pair 401325 (okPart401288 o pay) (okPart401325 o pay))) (Book.pair 401451 (Book.pair 401406 (okPart401366 o pay) (okPart401406 o pay)) (Book.pair 401505 (okPart401451 o pay) (okPart401505 o pay)))) (Book.pair 401729 (Book.pair 401640 (Book.pair 401605 (okPart401551 o pay) (okPart401605 o pay)) (Book.pair 401674 (okPart401640 o pay) (okPart401674 o pay))) (Book.pair 401770 (Book.pair 401748 (okPart401729 o pay) (okPart401748 o pay)) (Book.pair 401805 (okPart401770 o pay) (okPart401805 o pay)))))

end MelissenBridge.Graphs.C10
