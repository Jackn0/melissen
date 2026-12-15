import T.Tab10.C2.Page131072
import T.Tab10.C2.Page131132
import T.Tab10.C2.Page131177
import T.Tab10.C2.Page131243
import T.Tab10.C2.Page131307
import T.Tab10.C2.Page131368
import T.Tab10.C2.Page131418
import T.Tab10.C2.Page131467
import T.Tab10.C2.Page131536
import T.Tab10.C2.Page131602
import T.Tab10.C2.Page131659
import T.Tab10.C2.Page131701
import T.Tab10.C2.Page131749
import T.Tab10.C2.Page131797
import T.Tab10.C2.Page131843
import T.Tab10.C2.Page131897

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub131072 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub131072.done (Solved 10 T B) :=
  (Book.pair 131536 (Book.pair 131307 (Book.pair 131177 (Book.pair 131132 (okPart131072 o pay) (okPart131132 o pay)) (Book.pair 131243 (okPart131177 o pay) (okPart131243 o pay))) (Book.pair 131418 (Book.pair 131368 (okPart131307 o pay) (okPart131368 o pay)) (Book.pair 131467 (okPart131418 o pay) (okPart131467 o pay)))) (Book.pair 131749 (Book.pair 131659 (Book.pair 131602 (okPart131536 o pay) (okPart131602 o pay)) (Book.pair 131701 (okPart131659 o pay) (okPart131701 o pay))) (Book.pair 131843 (Book.pair 131797 (okPart131749 o pay) (okPart131797 o pay)) (Book.pair 131897 (okPart131843 o pay) (okPart131897 o pay)))))

end MelissenBridge.Graphs.C10
