import T.Tab8.Page25600
import T.Tab8.Page25640
import T.Tab8.Page25680
import T.Tab8.Page25720
import T.Tab8.Page25760
import T.Tab8.Page25800
import T.Tab8.Page25840
import T.Tab8.Page25880
import T.Tab8.Page25920
import T.Tab8.Page25960
import T.Tab8.Page26000
import T.Tab8.Page26040
import T.Tab8.Page26080
import T.Tab8.Page26120
import T.Tab8.Page26160
import T.Tab8.Page26200
import T.Tab8.Page26240
import T.Tab8.Page26280
import T.Tab8.Page26320
import T.Tab8.Page26360

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub25600 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub25600.done (Solved 8 T B) :=
  (Book.pair 26000 (Book.pair 25800 (Book.pair 25680 (Book.pair 25640 (okPart25600 o pay) (okPart25640 o pay)) (Book.pair 25720 (okPart25680 o pay) (Book.pair 25760 (okPart25720 o pay) (okPart25760 o pay)))) (Book.pair 25880 (Book.pair 25840 (okPart25800 o pay) (okPart25840 o pay)) (Book.pair 25920 (okPart25880 o pay) (Book.pair 25960 (okPart25920 o pay) (okPart25960 o pay))))) (Book.pair 26200 (Book.pair 26080 (Book.pair 26040 (okPart26000 o pay) (okPart26040 o pay)) (Book.pair 26120 (okPart26080 o pay) (Book.pair 26160 (okPart26120 o pay) (okPart26160 o pay)))) (Book.pair 26280 (Book.pair 26240 (okPart26200 o pay) (okPart26240 o pay)) (Book.pair 26320 (okPart26280 o pay) (Book.pair 26360 (okPart26320 o pay) (okPart26360 o pay))))))

end MelissenBridge.Graphs.C8
