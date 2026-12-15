import T.Tab10.C10.Page663118
import T.Tab10.C10.Page663165
import T.Tab10.C10.Page663216
import T.Tab10.C10.Page663274
import T.Tab10.C10.Page663330
import T.Tab10.C10.Page663380
import T.Tab10.C10.Page663421
import T.Tab10.C10.Page663460
import T.Tab10.C10.Page663490
import T.Tab10.C10.Page663522
import T.Tab10.C10.Page663549
import T.Tab10.C10.Page663596
import T.Tab10.C10.Page663644
import T.Tab10.C10.Page663706
import T.Tab10.C10.Page663770
import T.Tab10.C10.Page663835

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub663118 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub663118.done (Solved 10 T B) :=
  (Book.pair 663490 (Book.pair 663330 (Book.pair 663216 (Book.pair 663165 (okPart663118 o pay) (okPart663165 o pay)) (Book.pair 663274 (okPart663216 o pay) (okPart663274 o pay))) (Book.pair 663421 (Book.pair 663380 (okPart663330 o pay) (okPart663380 o pay)) (Book.pair 663460 (okPart663421 o pay) (okPart663460 o pay)))) (Book.pair 663644 (Book.pair 663549 (Book.pair 663522 (okPart663490 o pay) (okPart663522 o pay)) (Book.pair 663596 (okPart663549 o pay) (okPart663596 o pay))) (Book.pair 663770 (Book.pair 663706 (okPart663644 o pay) (okPart663706 o pay)) (Book.pair 663835 (okPart663770 o pay) (okPart663835 o pay)))))

end MelissenBridge.Graphs.C10
