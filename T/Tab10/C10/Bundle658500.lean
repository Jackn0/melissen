import T.Tab10.C10.Page658500
import T.Tab10.C10.Page658547
import T.Tab10.C10.Page658586
import T.Tab10.C10.Page658638
import T.Tab10.C10.Page658681
import T.Tab10.C10.Page658722
import T.Tab10.C10.Page658757
import T.Tab10.C10.Page658779
import T.Tab10.C10.Page658828
import T.Tab10.C10.Page658876
import T.Tab10.C10.Page658923
import T.Tab10.C10.Page658977
import T.Tab10.C10.Page659032
import T.Tab10.C10.Page659080
import T.Tab10.C10.Page659140
import T.Tab10.C10.Page659214

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub658500 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub658500.done (Solved 10 T B) :=
  (Book.pair 658828 (Book.pair 658681 (Book.pair 658586 (Book.pair 658547 (okPart658500 o pay) (okPart658547 o pay)) (Book.pair 658638 (okPart658586 o pay) (okPart658638 o pay))) (Book.pair 658757 (Book.pair 658722 (okPart658681 o pay) (okPart658722 o pay)) (Book.pair 658779 (okPart658757 o pay) (okPart658779 o pay)))) (Book.pair 659032 (Book.pair 658923 (Book.pair 658876 (okPart658828 o pay) (okPart658876 o pay)) (Book.pair 658977 (okPart658923 o pay) (okPart658977 o pay))) (Book.pair 659140 (Book.pair 659080 (okPart659032 o pay) (okPart659080 o pay)) (Book.pair 659214 (okPart659140 o pay) (okPart659214 o pay)))))

end MelissenBridge.Graphs.C10
