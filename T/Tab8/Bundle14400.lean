import T.Tab8.Page14400
import T.Tab8.Page14440
import T.Tab8.Page14480
import T.Tab8.Page14520
import T.Tab8.Page14560
import T.Tab8.Page14600
import T.Tab8.Page14640
import T.Tab8.Page14680
import T.Tab8.Page14720
import T.Tab8.Page14760
import T.Tab8.Page14800
import T.Tab8.Page14840
import T.Tab8.Page14880
import T.Tab8.Page14920
import T.Tab8.Page14960
import T.Tab8.Page15000
import T.Tab8.Page15040
import T.Tab8.Page15080
import T.Tab8.Page15120
import T.Tab8.Page15160

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub14400 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub14400.done (Solved 8 T B) :=
  (Book.pair 14800 (Book.pair 14600 (Book.pair 14480 (Book.pair 14440 (okPart14400 o pay) (okPart14440 o pay)) (Book.pair 14520 (okPart14480 o pay) (Book.pair 14560 (okPart14520 o pay) (okPart14560 o pay)))) (Book.pair 14680 (Book.pair 14640 (okPart14600 o pay) (okPart14640 o pay)) (Book.pair 14720 (okPart14680 o pay) (Book.pair 14760 (okPart14720 o pay) (okPart14760 o pay))))) (Book.pair 15000 (Book.pair 14880 (Book.pair 14840 (okPart14800 o pay) (okPart14840 o pay)) (Book.pair 14920 (okPart14880 o pay) (Book.pair 14960 (okPart14920 o pay) (okPart14960 o pay)))) (Book.pair 15080 (Book.pair 15040 (okPart15000 o pay) (okPart15040 o pay)) (Book.pair 15120 (okPart15080 o pay) (Book.pair 15160 (okPart15120 o pay) (okPart15160 o pay))))))

end MelissenBridge.Graphs.C8
