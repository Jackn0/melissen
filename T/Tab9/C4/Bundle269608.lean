import T.Tab9.C4.Page269608
import T.Tab9.C4.Page269647
import T.Tab9.C4.Page269681
import T.Tab9.C4.Page269726
import T.Tab9.C4.Page269771
import T.Tab9.C4.Page269838
import T.Tab9.C4.Page269890
import T.Tab9.C4.Page269936
import T.Tab9.C4.Page269986
import T.Tab9.C4.Page270039
import T.Tab9.C4.Page270071
import T.Tab9.C4.Page270101
import T.Tab9.C4.Page270142
import T.Tab9.C4.Page270198
import T.Tab9.C4.Page270233
import T.Tab9.C4.Page270272

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub269608 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub269608.done (Solved 9 T B) :=
  (Book.pair 269986 (Book.pair 269771 (Book.pair 269681 (Book.pair 269647 (okPart269608 o pay) (okPart269647 o pay)) (Book.pair 269726 (okPart269681 o pay) (okPart269726 o pay))) (Book.pair 269890 (Book.pair 269838 (okPart269771 o pay) (okPart269838 o pay)) (Book.pair 269936 (okPart269890 o pay) (okPart269936 o pay)))) (Book.pair 270142 (Book.pair 270071 (Book.pair 270039 (okPart269986 o pay) (okPart270039 o pay)) (Book.pair 270101 (okPart270071 o pay) (okPart270101 o pay))) (Book.pair 270233 (Book.pair 270198 (okPart270142 o pay) (okPart270198 o pay)) (Book.pair 270272 (okPart270233 o pay) (okPart270272 o pay)))))

end MelissenBridge.Graphs.C9
