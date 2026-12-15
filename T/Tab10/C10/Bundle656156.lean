import T.Tab10.C10.Page656156
import T.Tab10.C10.Page656216
import T.Tab10.C10.Page656275
import T.Tab10.C10.Page656334
import T.Tab10.C10.Page656375
import T.Tab10.C10.Page656425
import T.Tab10.C10.Page656478
import T.Tab10.C10.Page656525
import T.Tab10.C10.Page656567
import T.Tab10.C10.Page656615
import T.Tab10.C10.Page656646
import T.Tab10.C10.Page656679
import T.Tab10.C10.Page656734
import T.Tab10.C10.Page656779
import T.Tab10.C10.Page656814
import T.Tab10.C10.Page656868

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub656156 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub656156.done (Solved 10 T B) :=
  (Book.pair 656567 (Book.pair 656375 (Book.pair 656275 (Book.pair 656216 (okPart656156 o pay) (okPart656216 o pay)) (Book.pair 656334 (okPart656275 o pay) (okPart656334 o pay))) (Book.pair 656478 (Book.pair 656425 (okPart656375 o pay) (okPart656425 o pay)) (Book.pair 656525 (okPart656478 o pay) (okPart656525 o pay)))) (Book.pair 656734 (Book.pair 656646 (Book.pair 656615 (okPart656567 o pay) (okPart656615 o pay)) (Book.pair 656679 (okPart656646 o pay) (okPart656679 o pay))) (Book.pair 656814 (Book.pair 656779 (okPart656734 o pay) (okPart656779 o pay)) (Book.pair 656868 (okPart656814 o pay) (okPart656868 o pay)))))

end MelissenBridge.Graphs.C10
