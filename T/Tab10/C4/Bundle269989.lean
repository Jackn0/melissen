import T.Tab10.C4.Page269989
import T.Tab10.C4.Page270042
import T.Tab10.C4.Page270100
import T.Tab10.C4.Page270153
import T.Tab10.C4.Page270234
import T.Tab10.C4.Page270306
import T.Tab10.C4.Page270374
import T.Tab10.C4.Page270435
import T.Tab10.C4.Page270479
import T.Tab10.C4.Page270532
import T.Tab10.C4.Page270561
import T.Tab10.C4.Page270618
import T.Tab10.C4.Page270672
import T.Tab10.C4.Page270735
import T.Tab10.C4.Page270811
import T.Tab10.C4.Page270879

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub269989 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub269989.done (Solved 10 T B) :=
  (Book.pair 270479 (Book.pair 270234 (Book.pair 270100 (Book.pair 270042 (okPart269989 o pay) (okPart270042 o pay)) (Book.pair 270153 (okPart270100 o pay) (okPart270153 o pay))) (Book.pair 270374 (Book.pair 270306 (okPart270234 o pay) (okPart270306 o pay)) (Book.pair 270435 (okPart270374 o pay) (okPart270435 o pay)))) (Book.pair 270672 (Book.pair 270561 (Book.pair 270532 (okPart270479 o pay) (okPart270532 o pay)) (Book.pair 270618 (okPart270561 o pay) (okPart270618 o pay))) (Book.pair 270811 (Book.pair 270735 (okPart270672 o pay) (okPart270735 o pay)) (Book.pair 270879 (okPart270811 o pay) (okPart270879 o pay)))))

end MelissenBridge.Graphs.C10
