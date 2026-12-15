import T.Tab8.Page36000
import T.Tab8.Page36040
import T.Tab8.Page36080
import T.Tab8.Page36120
import T.Tab8.Page36160
import T.Tab8.Page36200
import T.Tab8.Page36240
import T.Tab8.Page36280
import T.Tab8.Page36320
import T.Tab8.Page36360
import T.Tab8.Page36400
import T.Tab8.Page36440
import T.Tab8.Page36480
import T.Tab8.Page36520
import T.Tab8.Page36560
import T.Tab8.Page36600
import T.Tab8.Page36640
import T.Tab8.Page36680
import T.Tab8.Page36720
import T.Tab8.Page36760

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub36000 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub36000.done (Solved 8 T B) :=
  (Book.pair 36400 (Book.pair 36200 (Book.pair 36080 (Book.pair 36040 (okPart36000 o pay) (okPart36040 o pay)) (Book.pair 36120 (okPart36080 o pay) (Book.pair 36160 (okPart36120 o pay) (okPart36160 o pay)))) (Book.pair 36280 (Book.pair 36240 (okPart36200 o pay) (okPart36240 o pay)) (Book.pair 36320 (okPart36280 o pay) (Book.pair 36360 (okPart36320 o pay) (okPart36360 o pay))))) (Book.pair 36600 (Book.pair 36480 (Book.pair 36440 (okPart36400 o pay) (okPart36440 o pay)) (Book.pair 36520 (okPart36480 o pay) (Book.pair 36560 (okPart36520 o pay) (okPart36560 o pay)))) (Book.pair 36680 (Book.pair 36640 (okPart36600 o pay) (okPart36640 o pay)) (Book.pair 36720 (okPart36680 o pay) (Book.pair 36760 (okPart36720 o pay) (okPart36760 o pay))))))

end MelissenBridge.Graphs.C8
