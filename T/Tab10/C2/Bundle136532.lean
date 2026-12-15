import T.Tab10.C2.Page136532
import T.Tab10.C2.Page136600
import T.Tab10.C2.Page136673
import T.Tab10.C2.Page136739
import T.Tab10.C2.Page136808
import T.Tab10.C2.Page136871
import T.Tab10.C2.Page136936
import T.Tab10.C2.Page137009
import T.Tab10.C2.Page137076
import T.Tab10.C2.Page137160
import T.Tab10.C2.Page137226
import T.Tab10.C2.Page137277
import T.Tab10.C2.Page137337
import T.Tab10.C2.Page137407
import T.Tab10.C2.Page137470
import T.Tab10.C2.Page137512

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub136532 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub136532.done (Solved 10 T B) :=
  (Book.pair 137076 (Book.pair 136808 (Book.pair 136673 (Book.pair 136600 (okPart136532 o pay) (okPart136600 o pay)) (Book.pair 136739 (okPart136673 o pay) (okPart136739 o pay))) (Book.pair 136936 (Book.pair 136871 (okPart136808 o pay) (okPart136871 o pay)) (Book.pair 137009 (okPart136936 o pay) (okPart137009 o pay)))) (Book.pair 137337 (Book.pair 137226 (Book.pair 137160 (okPart137076 o pay) (okPart137160 o pay)) (Book.pair 137277 (okPart137226 o pay) (okPart137277 o pay))) (Book.pair 137470 (Book.pair 137407 (okPart137337 o pay) (okPart137407 o pay)) (Book.pair 137512 (okPart137470 o pay) (okPart137512 o pay)))))

end MelissenBridge.Graphs.C10
