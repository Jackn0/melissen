import T.Tab10.C1.Page70225
import T.Tab10.C1.Page70279
import T.Tab10.C1.Page70325
import T.Tab10.C1.Page70374
import T.Tab10.C1.Page70433
import T.Tab10.C1.Page70508
import T.Tab10.C1.Page70565
import T.Tab10.C1.Page70618
import T.Tab10.C1.Page70677
import T.Tab10.C1.Page70748
import T.Tab10.C1.Page70820
import T.Tab10.C1.Page70894
import T.Tab10.C1.Page70973
import T.Tab10.C1.Page71033
import T.Tab10.C1.Page71109
import T.Tab10.C1.Page71160

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub70225 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub70225.done (Solved 10 T B) :=
  (Book.pair 70677 (Book.pair 70433 (Book.pair 70325 (Book.pair 70279 (okPart70225 o pay) (okPart70279 o pay)) (Book.pair 70374 (okPart70325 o pay) (okPart70374 o pay))) (Book.pair 70565 (Book.pair 70508 (okPart70433 o pay) (okPart70508 o pay)) (Book.pair 70618 (okPart70565 o pay) (okPart70618 o pay)))) (Book.pair 70973 (Book.pair 70820 (Book.pair 70748 (okPart70677 o pay) (okPart70748 o pay)) (Book.pair 70894 (okPart70820 o pay) (okPart70894 o pay))) (Book.pair 71109 (Book.pair 71033 (okPart70973 o pay) (okPart71033 o pay)) (Book.pair 71160 (okPart71109 o pay) (okPart71160 o pay)))))

end MelissenBridge.Graphs.C10
