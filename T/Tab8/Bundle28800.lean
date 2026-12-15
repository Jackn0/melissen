import T.Tab8.Page28800
import T.Tab8.Page28840
import T.Tab8.Page28880
import T.Tab8.Page28920
import T.Tab8.Page28960
import T.Tab8.Page29000
import T.Tab8.Page29040
import T.Tab8.Page29080
import T.Tab8.Page29120
import T.Tab8.Page29160
import T.Tab8.Page29200
import T.Tab8.Page29240
import T.Tab8.Page29280
import T.Tab8.Page29320
import T.Tab8.Page29360
import T.Tab8.Page29400
import T.Tab8.Page29440
import T.Tab8.Page29480
import T.Tab8.Page29520
import T.Tab8.Page29560

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub28800 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub28800.done (Solved 8 T B) :=
  (Book.pair 29200 (Book.pair 29000 (Book.pair 28880 (Book.pair 28840 (okPart28800 o pay) (okPart28840 o pay)) (Book.pair 28920 (okPart28880 o pay) (Book.pair 28960 (okPart28920 o pay) (okPart28960 o pay)))) (Book.pair 29080 (Book.pair 29040 (okPart29000 o pay) (okPart29040 o pay)) (Book.pair 29120 (okPart29080 o pay) (Book.pair 29160 (okPart29120 o pay) (okPart29160 o pay))))) (Book.pair 29400 (Book.pair 29280 (Book.pair 29240 (okPart29200 o pay) (okPart29240 o pay)) (Book.pair 29320 (okPart29280 o pay) (Book.pair 29360 (okPart29320 o pay) (okPart29360 o pay)))) (Book.pair 29480 (Book.pair 29440 (okPart29400 o pay) (okPart29440 o pay)) (Book.pair 29520 (okPart29480 o pay) (Book.pair 29560 (okPart29520 o pay) (okPart29560 o pay))))))

end MelissenBridge.Graphs.C8
