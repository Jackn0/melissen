import T.Tab8.Page32800
import T.Tab8.Page32840
import T.Tab8.Page32880
import T.Tab8.Page32920
import T.Tab8.Page32960
import T.Tab8.Page33000
import T.Tab8.Page33040
import T.Tab8.Page33080
import T.Tab8.Page33120
import T.Tab8.Page33160
import T.Tab8.Page33200
import T.Tab8.Page33240
import T.Tab8.Page33280
import T.Tab8.Page33320
import T.Tab8.Page33360
import T.Tab8.Page33400
import T.Tab8.Page33440
import T.Tab8.Page33480
import T.Tab8.Page33520
import T.Tab8.Page33560

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub32800 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub32800.done (Solved 8 T B) :=
  (Book.pair 33200 (Book.pair 33000 (Book.pair 32880 (Book.pair 32840 (okPart32800 o pay) (okPart32840 o pay)) (Book.pair 32920 (okPart32880 o pay) (Book.pair 32960 (okPart32920 o pay) (okPart32960 o pay)))) (Book.pair 33080 (Book.pair 33040 (okPart33000 o pay) (okPart33040 o pay)) (Book.pair 33120 (okPart33080 o pay) (Book.pair 33160 (okPart33120 o pay) (okPart33160 o pay))))) (Book.pair 33400 (Book.pair 33280 (Book.pair 33240 (okPart33200 o pay) (okPart33240 o pay)) (Book.pair 33320 (okPart33280 o pay) (Book.pair 33360 (okPart33320 o pay) (okPart33360 o pay)))) (Book.pair 33480 (Book.pair 33440 (okPart33400 o pay) (okPart33440 o pay)) (Book.pair 33520 (okPart33480 o pay) (Book.pair 33560 (okPart33520 o pay) (okPart33560 o pay))))))

end MelissenBridge.Graphs.C8
