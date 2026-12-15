import T.Tab10.C14.Page920522
import T.Tab10.C14.Page920571
import T.Tab10.C14.Page920625
import T.Tab10.C14.Page920684
import T.Tab10.C14.Page920740
import T.Tab10.C14.Page920794
import T.Tab10.C14.Page920840
import T.Tab10.C14.Page920885
import T.Tab10.C14.Page920938
import T.Tab10.C14.Page920992
import T.Tab10.C14.Page921046
import T.Tab10.C14.Page921095
import T.Tab10.C14.Page921143
import T.Tab10.C14.Page921202
import T.Tab10.C14.Page921243
import T.Tab10.C14.Page921280

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub920522 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub920522.done (Solved 10 T B) :=
  (Book.pair 920938 (Book.pair 920740 (Book.pair 920625 (Book.pair 920571 (okPart920522 o pay) (okPart920571 o pay)) (Book.pair 920684 (okPart920625 o pay) (okPart920684 o pay))) (Book.pair 920840 (Book.pair 920794 (okPart920740 o pay) (okPart920794 o pay)) (Book.pair 920885 (okPart920840 o pay) (okPart920885 o pay)))) (Book.pair 921143 (Book.pair 921046 (Book.pair 920992 (okPart920938 o pay) (okPart920992 o pay)) (Book.pair 921095 (okPart921046 o pay) (okPart921095 o pay))) (Book.pair 921243 (Book.pair 921202 (okPart921143 o pay) (okPart921202 o pay)) (Book.pair 921280 (okPart921243 o pay) (okPart921280 o pay)))))

end MelissenBridge.Graphs.C10
