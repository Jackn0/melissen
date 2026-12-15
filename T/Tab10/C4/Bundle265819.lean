import T.Tab10.C4.Page265819
import T.Tab10.C4.Page265867
import T.Tab10.C4.Page265930
import T.Tab10.C4.Page266006
import T.Tab10.C4.Page266040
import T.Tab10.C4.Page266041
import T.Tab10.C4.Page266079
import T.Tab10.C4.Page266137
import T.Tab10.C4.Page266187
import T.Tab10.C4.Page266233
import T.Tab10.C4.Page266288
import T.Tab10.C4.Page266370
import T.Tab10.C4.Page266421
import T.Tab10.C4.Page266475
import T.Tab10.C4.Page266532
import T.Tab10.C4.Page266583

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub265819 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub265819.done (Solved 10 T B) :=
  (Book.pair 266187 (Book.pair 266040 (Book.pair 265930 (Book.pair 265867 (okPart265819 o pay) (okPart265867 o pay)) (Book.pair 266006 (okPart265930 o pay) (okPart266006 o pay))) (Book.pair 266079 (Book.pair 266041 (okPart266040 o pay) (okPart266041 o pay)) (Book.pair 266137 (okPart266079 o pay) (okPart266137 o pay)))) (Book.pair 266421 (Book.pair 266288 (Book.pair 266233 (okPart266187 o pay) (okPart266233 o pay)) (Book.pair 266370 (okPart266288 o pay) (okPart266370 o pay))) (Book.pair 266532 (Book.pair 266475 (okPart266421 o pay) (okPart266475 o pay)) (Book.pair 266583 (okPart266532 o pay) (okPart266583 o pay)))))

end MelissenBridge.Graphs.C10
