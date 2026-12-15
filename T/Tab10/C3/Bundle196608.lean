import T.Tab10.C3.Page196608
import T.Tab10.C3.Page196667
import T.Tab10.C3.Page196707
import T.Tab10.C3.Page196740
import T.Tab10.C3.Page196793
import T.Tab10.C3.Page196856
import T.Tab10.C3.Page196915
import T.Tab10.C3.Page196962
import T.Tab10.C3.Page197025
import T.Tab10.C3.Page197079
import T.Tab10.C3.Page197125
import T.Tab10.C3.Page197184
import T.Tab10.C3.Page197246
import T.Tab10.C3.Page197304
import T.Tab10.C3.Page197351
import T.Tab10.C3.Page197427

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub196608 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub196608.done (Solved 10 T B) :=
  (Book.pair 197025 (Book.pair 196793 (Book.pair 196707 (Book.pair 196667 (okPart196608 o pay) (okPart196667 o pay)) (Book.pair 196740 (okPart196707 o pay) (okPart196740 o pay))) (Book.pair 196915 (Book.pair 196856 (okPart196793 o pay) (okPart196856 o pay)) (Book.pair 196962 (okPart196915 o pay) (okPart196962 o pay)))) (Book.pair 197246 (Book.pair 197125 (Book.pair 197079 (okPart197025 o pay) (okPart197079 o pay)) (Book.pair 197184 (okPart197125 o pay) (okPart197184 o pay))) (Book.pair 197351 (Book.pair 197304 (okPart197246 o pay) (okPart197304 o pay)) (Book.pair 197427 (okPart197351 o pay) (okPart197427 o pay)))))

end MelissenBridge.Graphs.C10
