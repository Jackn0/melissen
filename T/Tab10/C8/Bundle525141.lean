import T.Tab10.C8.Page525141
import T.Tab10.C8.Page525203
import T.Tab10.C8.Page525262
import T.Tab10.C8.Page525321
import T.Tab10.C8.Page525373
import T.Tab10.C8.Page525419
import T.Tab10.C8.Page525455
import T.Tab10.C8.Page525502
import T.Tab10.C8.Page525546
import T.Tab10.C8.Page525609
import T.Tab10.C8.Page525657
import T.Tab10.C8.Page525707
import T.Tab10.C8.Page525755
import T.Tab10.C8.Page525821
import T.Tab10.C8.Page525872
import T.Tab10.C8.Page525947

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub525141 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub525141.done (Solved 10 T B) :=
  (Book.pair 525546 (Book.pair 525373 (Book.pair 525262 (Book.pair 525203 (okPart525141 o pay) (okPart525203 o pay)) (Book.pair 525321 (okPart525262 o pay) (okPart525321 o pay))) (Book.pair 525455 (Book.pair 525419 (okPart525373 o pay) (okPart525419 o pay)) (Book.pair 525502 (okPart525455 o pay) (okPart525502 o pay)))) (Book.pair 525755 (Book.pair 525657 (Book.pair 525609 (okPart525546 o pay) (okPart525609 o pay)) (Book.pair 525707 (okPart525657 o pay) (okPart525707 o pay))) (Book.pair 525872 (Book.pair 525821 (okPart525755 o pay) (okPart525821 o pay)) (Book.pair 525947 (okPart525872 o pay) (okPart525947 o pay)))))

end MelissenBridge.Graphs.C10
