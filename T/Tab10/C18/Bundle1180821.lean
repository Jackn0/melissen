import T.Tab10.C18.Page1180821
import T.Tab10.C18.Page1180855
import T.Tab10.C18.Page1180865
import T.Tab10.C18.Page1180873
import T.Tab10.C18.Page1180890
import T.Tab10.C18.Page1180905
import T.Tab10.C18.Page1180922
import T.Tab10.C18.Page1180949
import T.Tab10.C18.Page1181005
import T.Tab10.C18.Page1181062
import T.Tab10.C18.Page1181125
import T.Tab10.C18.Page1181177
import T.Tab10.C18.Page1181235
import T.Tab10.C18.Page1181282
import T.Tab10.C18.Page1181333
import T.Tab10.C18.Page1181386

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub1180821 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub1180821.done (Solved 10 T B) :=
  (Book.pair 1181005 (Book.pair 1180890 (Book.pair 1180865 (Book.pair 1180855 (okPart1180821 o pay) (okPart1180855 o pay)) (Book.pair 1180873 (okPart1180865 o pay) (okPart1180873 o pay))) (Book.pair 1180922 (Book.pair 1180905 (okPart1180890 o pay) (okPart1180905 o pay)) (Book.pair 1180949 (okPart1180922 o pay) (okPart1180949 o pay)))) (Book.pair 1181235 (Book.pair 1181125 (Book.pair 1181062 (okPart1181005 o pay) (okPart1181062 o pay)) (Book.pair 1181177 (okPart1181125 o pay) (okPart1181177 o pay))) (Book.pair 1181333 (Book.pair 1181282 (okPart1181235 o pay) (okPart1181282 o pay)) (Book.pair 1181386 (okPart1181333 o pay) (okPart1181386 o pay)))))

end MelissenBridge.Graphs.C10
