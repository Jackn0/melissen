import T.Tab10.C4.Page267527
import T.Tab10.C4.Page267594
import T.Tab10.C4.Page267648
import T.Tab10.C4.Page267700
import T.Tab10.C4.Page267745
import T.Tab10.C4.Page267785
import T.Tab10.C4.Page267843
import T.Tab10.C4.Page267894
import T.Tab10.C4.Page267963
import T.Tab10.C4.Page268018
import T.Tab10.C4.Page268078
import T.Tab10.C4.Page268142
import T.Tab10.C4.Page268195
import T.Tab10.C4.Page268229
import T.Tab10.C4.Page268286
import T.Tab10.C4.Page268330

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub267527 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub267527.done (Solved 10 T B) :=
  (Book.pair 267963 (Book.pair 267745 (Book.pair 267648 (Book.pair 267594 (okPart267527 o pay) (okPart267594 o pay)) (Book.pair 267700 (okPart267648 o pay) (okPart267700 o pay))) (Book.pair 267843 (Book.pair 267785 (okPart267745 o pay) (okPart267785 o pay)) (Book.pair 267894 (okPart267843 o pay) (okPart267894 o pay)))) (Book.pair 268195 (Book.pair 268078 (Book.pair 268018 (okPart267963 o pay) (okPart268018 o pay)) (Book.pair 268142 (okPart268078 o pay) (okPart268142 o pay))) (Book.pair 268286 (Book.pair 268229 (okPart268195 o pay) (okPart268229 o pay)) (Book.pair 268330 (okPart268286 o pay) (okPart268330 o pay)))))

end MelissenBridge.Graphs.C10
