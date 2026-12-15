import T.Tab10.C14.Page923621
import T.Tab10.C14.Page923679
import T.Tab10.C14.Page923730
import T.Tab10.C14.Page923772
import T.Tab10.C14.Page923819
import T.Tab10.C14.Page923854
import T.Tab10.C14.Page923900
import T.Tab10.C14.Page923943
import T.Tab10.C14.Page923989
import T.Tab10.C14.Page924037
import T.Tab10.C14.Page924084
import T.Tab10.C14.Page924131
import T.Tab10.C14.Page924174
import T.Tab10.C14.Page924220
import T.Tab10.C14.Page924284
import T.Tab10.C14.Page924350

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub923621 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub923621.done (Solved 10 T B) :=
  (Book.pair 923989 (Book.pair 923819 (Book.pair 923730 (Book.pair 923679 (okPart923621 o pay) (okPart923679 o pay)) (Book.pair 923772 (okPart923730 o pay) (okPart923772 o pay))) (Book.pair 923900 (Book.pair 923854 (okPart923819 o pay) (okPart923854 o pay)) (Book.pair 923943 (okPart923900 o pay) (okPart923943 o pay)))) (Book.pair 924174 (Book.pair 924084 (Book.pair 924037 (okPart923989 o pay) (okPart924037 o pay)) (Book.pair 924131 (okPart924084 o pay) (okPart924131 o pay))) (Book.pair 924284 (Book.pair 924220 (okPart924174 o pay) (okPart924220 o pay)) (Book.pair 924350 (okPart924284 o pay) (okPart924350 o pay)))))

end MelissenBridge.Graphs.C10
