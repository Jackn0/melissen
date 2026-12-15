import T.Tab8.Page17600
import T.Tab8.Page17640
import T.Tab8.Page17680
import T.Tab8.Page17720
import T.Tab8.Page17760
import T.Tab8.Page17800
import T.Tab8.Page17840
import T.Tab8.Page17880
import T.Tab8.Page17920
import T.Tab8.Page17960
import T.Tab8.Page18000
import T.Tab8.Page18040
import T.Tab8.Page18080
import T.Tab8.Page18120
import T.Tab8.Page18160
import T.Tab8.Page18200
import T.Tab8.Page18240
import T.Tab8.Page18280
import T.Tab8.Page18320
import T.Tab8.Page18360

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub17600 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub17600.done (Solved 8 T B) :=
  (Book.pair 18000 (Book.pair 17800 (Book.pair 17680 (Book.pair 17640 (okPart17600 o pay) (okPart17640 o pay)) (Book.pair 17720 (okPart17680 o pay) (Book.pair 17760 (okPart17720 o pay) (okPart17760 o pay)))) (Book.pair 17880 (Book.pair 17840 (okPart17800 o pay) (okPart17840 o pay)) (Book.pair 17920 (okPart17880 o pay) (Book.pair 17960 (okPart17920 o pay) (okPart17960 o pay))))) (Book.pair 18200 (Book.pair 18080 (Book.pair 18040 (okPart18000 o pay) (okPart18040 o pay)) (Book.pair 18120 (okPart18080 o pay) (Book.pair 18160 (okPart18120 o pay) (okPart18160 o pay)))) (Book.pair 18280 (Book.pair 18240 (okPart18200 o pay) (okPart18240 o pay)) (Book.pair 18320 (okPart18280 o pay) (Book.pair 18360 (okPart18320 o pay) (okPart18360 o pay))))))

end MelissenBridge.Graphs.C8
