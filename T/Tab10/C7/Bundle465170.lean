import T.Tab10.C7.Page465170
import T.Tab10.C7.Page465220
import T.Tab10.C7.Page465258
import T.Tab10.C7.Page465300
import T.Tab10.C7.Page465339
import T.Tab10.C7.Page465403
import T.Tab10.C7.Page465450
import T.Tab10.C7.Page465495
import T.Tab10.C7.Page465540
import T.Tab10.C7.Page465585
import T.Tab10.C7.Page465628
import T.Tab10.C7.Page465677
import T.Tab10.C7.Page465743
import T.Tab10.C7.Page465803
import T.Tab10.C7.Page465858
import T.Tab10.C7.Page465900

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub465170 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub465170.done (Solved 10 T B) :=
  (Book.pair 465540 (Book.pair 465339 (Book.pair 465258 (Book.pair 465220 (okPart465170 o pay) (okPart465220 o pay)) (Book.pair 465300 (okPart465258 o pay) (okPart465300 o pay))) (Book.pair 465450 (Book.pair 465403 (okPart465339 o pay) (okPart465403 o pay)) (Book.pair 465495 (okPart465450 o pay) (okPart465495 o pay)))) (Book.pair 465743 (Book.pair 465628 (Book.pair 465585 (okPart465540 o pay) (okPart465585 o pay)) (Book.pair 465677 (okPart465628 o pay) (okPart465677 o pay))) (Book.pair 465858 (Book.pair 465803 (okPart465743 o pay) (okPart465803 o pay)) (Book.pair 465900 (okPart465858 o pay) (okPart465900 o pay)))))

end MelissenBridge.Graphs.C10
