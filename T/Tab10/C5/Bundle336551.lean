import T.Tab10.C5.Page336551
import T.Tab10.C5.Page336599
import T.Tab10.C5.Page336645
import T.Tab10.C5.Page336693
import T.Tab10.C5.Page336757
import T.Tab10.C5.Page336807
import T.Tab10.C5.Page336869
import T.Tab10.C5.Page336927
import T.Tab10.C5.Page336961
import T.Tab10.C5.Page337025
import T.Tab10.C5.Page337081
import T.Tab10.C5.Page337140
import T.Tab10.C5.Page337197
import T.Tab10.C5.Page337257
import T.Tab10.C5.Page337325
import T.Tab10.C5.Page337374

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub336551 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub336551.done (Solved 10 T B) :=
  (Book.pair 336961 (Book.pair 336757 (Book.pair 336645 (Book.pair 336599 (okPart336551 o pay) (okPart336599 o pay)) (Book.pair 336693 (okPart336645 o pay) (okPart336693 o pay))) (Book.pair 336869 (Book.pair 336807 (okPart336757 o pay) (okPart336807 o pay)) (Book.pair 336927 (okPart336869 o pay) (okPart336927 o pay)))) (Book.pair 337197 (Book.pair 337081 (Book.pair 337025 (okPart336961 o pay) (okPart337025 o pay)) (Book.pair 337140 (okPart337081 o pay) (okPart337140 o pay))) (Book.pair 337325 (Book.pair 337257 (okPart337197 o pay) (okPart337257 o pay)) (Book.pair 337374 (okPart337325 o pay) (okPart337374 o pay)))))

end MelissenBridge.Graphs.C10
