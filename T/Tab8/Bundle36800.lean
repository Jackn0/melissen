import T.Tab8.Page36800
import T.Tab8.Page36840
import T.Tab8.Page36880
import T.Tab8.Page36920
import T.Tab8.Page36960
import T.Tab8.Page37000
import T.Tab8.Page37040
import T.Tab8.Page37080

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub36800 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub36800.done (Solved 8 T B) :=
  (Book.pair 36960 (Book.pair 36880 (Book.pair 36840 (okPart36800 o pay) (okPart36840 o pay)) (Book.pair 36920 (okPart36880 o pay) (okPart36920 o pay))) (Book.pair 37040 (Book.pair 37000 (okPart36960 o pay) (okPart37000 o pay)) (Book.pair 37080 (okPart37040 o pay) (okPart37080 o pay))))

end MelissenBridge.Graphs.C8
