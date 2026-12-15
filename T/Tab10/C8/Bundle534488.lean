import T.Tab10.C8.Page534488
import T.Tab10.C8.Page534536
import T.Tab10.C8.Page534577
import T.Tab10.C8.Page534617
import T.Tab10.C8.Page534662
import T.Tab10.C8.Page534709
import T.Tab10.C8.Page534757
import T.Tab10.C8.Page534811
import T.Tab10.C8.Page534861
import T.Tab10.C8.Page534921
import T.Tab10.C8.Page534988
import T.Tab10.C8.Page535046
import T.Tab10.C8.Page535086
import T.Tab10.C8.Page535147
import T.Tab10.C8.Page535201
import T.Tab10.C8.Page535262

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub534488 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub534488.done (Solved 10 T B) :=
  (Book.pair 534861 (Book.pair 534662 (Book.pair 534577 (Book.pair 534536 (okPart534488 o pay) (okPart534536 o pay)) (Book.pair 534617 (okPart534577 o pay) (okPart534617 o pay))) (Book.pair 534757 (Book.pair 534709 (okPart534662 o pay) (okPart534709 o pay)) (Book.pair 534811 (okPart534757 o pay) (okPart534811 o pay)))) (Book.pair 535086 (Book.pair 534988 (Book.pair 534921 (okPart534861 o pay) (okPart534921 o pay)) (Book.pair 535046 (okPart534988 o pay) (okPart535046 o pay))) (Book.pair 535201 (Book.pair 535147 (okPart535086 o pay) (okPart535147 o pay)) (Book.pair 535262 (okPart535201 o pay) (okPart535262 o pay)))))

end MelissenBridge.Graphs.C10
