import T.Tab10.C8.Page528387
import T.Tab10.C8.Page528434
import T.Tab10.C8.Page528483
import T.Tab10.C8.Page528536
import T.Tab10.C8.Page528597
import T.Tab10.C8.Page528648
import T.Tab10.C8.Page528719
import T.Tab10.C8.Page528784
import T.Tab10.C8.Page528840
import T.Tab10.C8.Page528894
import T.Tab10.C8.Page528944
import T.Tab10.C8.Page528995
import T.Tab10.C8.Page529049
import T.Tab10.C8.Page529087
import T.Tab10.C8.Page529145
import T.Tab10.C8.Page529210

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub528387 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub528387.done (Solved 10 T B) :=
  (Book.pair 528840 (Book.pair 528597 (Book.pair 528483 (Book.pair 528434 (okPart528387 o pay) (okPart528434 o pay)) (Book.pair 528536 (okPart528483 o pay) (okPart528536 o pay))) (Book.pair 528719 (Book.pair 528648 (okPart528597 o pay) (okPart528648 o pay)) (Book.pair 528784 (okPart528719 o pay) (okPart528784 o pay)))) (Book.pair 529049 (Book.pair 528944 (Book.pair 528894 (okPart528840 o pay) (okPart528894 o pay)) (Book.pair 528995 (okPart528944 o pay) (okPart528995 o pay))) (Book.pair 529145 (Book.pair 529087 (okPart529049 o pay) (okPart529087 o pay)) (Book.pair 529210 (okPart529145 o pay) (okPart529210 o pay)))))

end MelissenBridge.Graphs.C10
