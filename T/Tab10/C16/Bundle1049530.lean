import T.Tab10.C16.Page1049530
import T.Tab10.C16.Page1049597
import T.Tab10.C16.Page1049650
import T.Tab10.C16.Page1049706
import T.Tab10.C16.Page1049765
import T.Tab10.C16.Page1049838
import T.Tab10.C16.Page1049882
import T.Tab10.C16.Page1049948
import T.Tab10.C16.Page1049988
import T.Tab10.C16.Page1050025
import T.Tab10.C16.Page1050063
import T.Tab10.C16.Page1050117
import T.Tab10.C16.Page1050175
import T.Tab10.C16.Page1050230
import T.Tab10.C16.Page1050266
import T.Tab10.C16.Page1050314

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub1049530 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub1049530.done (Solved 10 T B) :=
  (Book.pair 1049988 (Book.pair 1049765 (Book.pair 1049650 (Book.pair 1049597 (okPart1049530 o pay) (okPart1049597 o pay)) (Book.pair 1049706 (okPart1049650 o pay) (okPart1049706 o pay))) (Book.pair 1049882 (Book.pair 1049838 (okPart1049765 o pay) (okPart1049838 o pay)) (Book.pair 1049948 (okPart1049882 o pay) (okPart1049948 o pay)))) (Book.pair 1050175 (Book.pair 1050063 (Book.pair 1050025 (okPart1049988 o pay) (okPart1050025 o pay)) (Book.pair 1050117 (okPart1050063 o pay) (okPart1050117 o pay))) (Book.pair 1050266 (Book.pair 1050230 (okPart1050175 o pay) (okPart1050230 o pay)) (Book.pair 1050314 (okPart1050266 o pay) (okPart1050314 o pay)))))

end MelissenBridge.Graphs.C10
