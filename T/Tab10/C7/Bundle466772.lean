import T.Tab10.C7.Page466772
import T.Tab10.C7.Page466836
import T.Tab10.C7.Page466890
import T.Tab10.C7.Page466942
import T.Tab10.C7.Page466990
import T.Tab10.C7.Page467028
import T.Tab10.C7.Page467073
import T.Tab10.C7.Page467119
import T.Tab10.C7.Page467181
import T.Tab10.C7.Page467226
import T.Tab10.C7.Page467260
import T.Tab10.C7.Page467292
import T.Tab10.C7.Page467335
import T.Tab10.C7.Page467378
import T.Tab10.C7.Page467429
import T.Tab10.C7.Page467471

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub466772 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub466772.done (Solved 10 T B) :=
  (Book.pair 467181 (Book.pair 466990 (Book.pair 466890 (Book.pair 466836 (okPart466772 o pay) (okPart466836 o pay)) (Book.pair 466942 (okPart466890 o pay) (okPart466942 o pay))) (Book.pair 467073 (Book.pair 467028 (okPart466990 o pay) (okPart467028 o pay)) (Book.pair 467119 (okPart467073 o pay) (okPart467119 o pay)))) (Book.pair 467335 (Book.pair 467260 (Book.pair 467226 (okPart467181 o pay) (okPart467226 o pay)) (Book.pair 467292 (okPart467260 o pay) (okPart467292 o pay))) (Book.pair 467429 (Book.pair 467378 (okPart467335 o pay) (okPart467378 o pay)) (Book.pair 467471 (okPart467429 o pay) (okPart467471 o pay)))))

end MelissenBridge.Graphs.C10
