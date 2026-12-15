import T.Tab10.C7.Page461122
import T.Tab10.C7.Page461198
import T.Tab10.C7.Page461277
import T.Tab10.C7.Page461356
import T.Tab10.C7.Page461420
import T.Tab10.C7.Page461495
import T.Tab10.C7.Page461551
import T.Tab10.C7.Page461604
import T.Tab10.C7.Page461661
import T.Tab10.C7.Page461729
import T.Tab10.C7.Page461779
import T.Tab10.C7.Page461831
import T.Tab10.C7.Page461871
import T.Tab10.C7.Page461914
import T.Tab10.C7.Page461990
import T.Tab10.C7.Page462070

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub461122 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub461122.done (Solved 10 T B) :=
  (Book.pair 461661 (Book.pair 461420 (Book.pair 461277 (Book.pair 461198 (okPart461122 o pay) (okPart461198 o pay)) (Book.pair 461356 (okPart461277 o pay) (okPart461356 o pay))) (Book.pair 461551 (Book.pair 461495 (okPart461420 o pay) (okPart461495 o pay)) (Book.pair 461604 (okPart461551 o pay) (okPart461604 o pay)))) (Book.pair 461871 (Book.pair 461779 (Book.pair 461729 (okPart461661 o pay) (okPart461729 o pay)) (Book.pair 461831 (okPart461779 o pay) (okPart461831 o pay))) (Book.pair 461990 (Book.pair 461914 (okPart461871 o pay) (okPart461914 o pay)) (Book.pair 462070 (okPart461990 o pay) (okPart462070 o pay)))))

end MelissenBridge.Graphs.C10
