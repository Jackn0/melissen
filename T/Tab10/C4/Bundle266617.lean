import T.Tab10.C4.Page266617
import T.Tab10.C4.Page266651
import T.Tab10.C4.Page266697
import T.Tab10.C4.Page266745
import T.Tab10.C4.Page266802
import T.Tab10.C4.Page266863
import T.Tab10.C4.Page266926
import T.Tab10.C4.Page266984
import T.Tab10.C4.Page267035
import T.Tab10.C4.Page267088
import T.Tab10.C4.Page267147
import T.Tab10.C4.Page267202
import T.Tab10.C4.Page267263
import T.Tab10.C4.Page267315
import T.Tab10.C4.Page267370
import T.Tab10.C4.Page267448

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub266617 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub266617.done (Solved 10 T B) :=
  (Book.pair 267035 (Book.pair 266802 (Book.pair 266697 (Book.pair 266651 (okPart266617 o pay) (okPart266651 o pay)) (Book.pair 266745 (okPart266697 o pay) (okPart266745 o pay))) (Book.pair 266926 (Book.pair 266863 (okPart266802 o pay) (okPart266863 o pay)) (Book.pair 266984 (okPart266926 o pay) (okPart266984 o pay)))) (Book.pair 267263 (Book.pair 267147 (Book.pair 267088 (okPart267035 o pay) (okPart267088 o pay)) (Book.pair 267202 (okPart267147 o pay) (okPart267202 o pay))) (Book.pair 267370 (Book.pair 267315 (okPart267263 o pay) (okPart267315 o pay)) (Book.pair 267448 (okPart267370 o pay) (okPart267448 o pay)))))

end MelissenBridge.Graphs.C10
