import T.Tab10.C7.Page462808
import T.Tab10.C7.Page462858
import T.Tab10.C7.Page462914
import T.Tab10.C7.Page462952
import T.Tab10.C7.Page462971
import T.Tab10.C7.Page463000
import T.Tab10.C7.Page463026
import T.Tab10.C7.Page463052
import T.Tab10.C7.Page463077
import T.Tab10.C7.Page463129
import T.Tab10.C7.Page463185
import T.Tab10.C7.Page463240
import T.Tab10.C7.Page463285
import T.Tab10.C7.Page463331
import T.Tab10.C7.Page463385
import T.Tab10.C7.Page463438

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub462808 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub462808.done (Solved 10 T B) :=
  (Book.pair 463077 (Book.pair 462971 (Book.pair 462914 (Book.pair 462858 (okPart462808 o pay) (okPart462858 o pay)) (Book.pair 462952 (okPart462914 o pay) (okPart462952 o pay))) (Book.pair 463026 (Book.pair 463000 (okPart462971 o pay) (okPart463000 o pay)) (Book.pair 463052 (okPart463026 o pay) (okPart463052 o pay)))) (Book.pair 463285 (Book.pair 463185 (Book.pair 463129 (okPart463077 o pay) (okPart463129 o pay)) (Book.pair 463240 (okPart463185 o pay) (okPart463240 o pay))) (Book.pair 463385 (Book.pair 463331 (okPart463285 o pay) (okPart463331 o pay)) (Book.pair 463438 (okPart463385 o pay) (okPart463438 o pay)))))

end MelissenBridge.Graphs.C10
