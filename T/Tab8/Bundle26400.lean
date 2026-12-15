import T.Tab8.Page26400
import T.Tab8.Page26440
import T.Tab8.Page26480
import T.Tab8.Page26520
import T.Tab8.Page26560
import T.Tab8.Page26600
import T.Tab8.Page26640
import T.Tab8.Page26680
import T.Tab8.Page26720
import T.Tab8.Page26760
import T.Tab8.Page26800
import T.Tab8.Page26840
import T.Tab8.Page26880
import T.Tab8.Page26920
import T.Tab8.Page26960
import T.Tab8.Page27000
import T.Tab8.Page27040
import T.Tab8.Page27080
import T.Tab8.Page27120
import T.Tab8.Page27160

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub26400 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub26400.done (Solved 8 T B) :=
  (Book.pair 26800 (Book.pair 26600 (Book.pair 26480 (Book.pair 26440 (okPart26400 o pay) (okPart26440 o pay)) (Book.pair 26520 (okPart26480 o pay) (Book.pair 26560 (okPart26520 o pay) (okPart26560 o pay)))) (Book.pair 26680 (Book.pair 26640 (okPart26600 o pay) (okPart26640 o pay)) (Book.pair 26720 (okPart26680 o pay) (Book.pair 26760 (okPart26720 o pay) (okPart26760 o pay))))) (Book.pair 27000 (Book.pair 26880 (Book.pair 26840 (okPart26800 o pay) (okPart26840 o pay)) (Book.pair 26920 (okPart26880 o pay) (Book.pair 26960 (okPart26920 o pay) (okPart26960 o pay)))) (Book.pair 27080 (Book.pair 27040 (okPart27000 o pay) (okPart27040 o pay)) (Book.pair 27120 (okPart27080 o pay) (Book.pair 27160 (okPart27120 o pay) (okPart27160 o pay))))))

end MelissenBridge.Graphs.C8
