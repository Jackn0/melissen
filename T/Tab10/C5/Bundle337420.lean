import T.Tab10.C5.Page337420
import T.Tab10.C5.Page337452
import T.Tab10.C5.Page337498
import T.Tab10.C5.Page337545
import T.Tab10.C5.Page337590
import T.Tab10.C5.Page337627
import T.Tab10.C5.Page337664
import T.Tab10.C5.Page337703
import T.Tab10.C5.Page337744
import T.Tab10.C5.Page337800
import T.Tab10.C5.Page337839
import T.Tab10.C5.Page337896

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub337420 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub337420.done (Solved 10 T B) :=
  (Book.pair 337664 (Book.pair 337545 (Book.pair 337452 (okPart337420 o pay) (Book.pair 337498 (okPart337452 o pay) (okPart337498 o pay))) (Book.pair 337590 (okPart337545 o pay) (Book.pair 337627 (okPart337590 o pay) (okPart337627 o pay)))) (Book.pair 337800 (Book.pair 337703 (okPart337664 o pay) (Book.pair 337744 (okPart337703 o pay) (okPart337744 o pay))) (Book.pair 337839 (okPart337800 o pay) (Book.pair 337896 (okPart337839 o pay) (okPart337896 o pay)))))

end MelissenBridge.Graphs.C10
