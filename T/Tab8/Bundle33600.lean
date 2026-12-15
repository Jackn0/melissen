import T.Tab8.Page33600
import T.Tab8.Page33640
import T.Tab8.Page33680
import T.Tab8.Page33720
import T.Tab8.Page33760
import T.Tab8.Page33800
import T.Tab8.Page33840
import T.Tab8.Page33880
import T.Tab8.Page33920
import T.Tab8.Page33960
import T.Tab8.Page34000
import T.Tab8.Page34040
import T.Tab8.Page34080
import T.Tab8.Page34120
import T.Tab8.Page34160
import T.Tab8.Page34200
import T.Tab8.Page34240
import T.Tab8.Page34280
import T.Tab8.Page34320
import T.Tab8.Page34360

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub33600 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub33600.done (Solved 8 T B) :=
  (Book.pair 34000 (Book.pair 33800 (Book.pair 33680 (Book.pair 33640 (okPart33600 o pay) (okPart33640 o pay)) (Book.pair 33720 (okPart33680 o pay) (Book.pair 33760 (okPart33720 o pay) (okPart33760 o pay)))) (Book.pair 33880 (Book.pair 33840 (okPart33800 o pay) (okPart33840 o pay)) (Book.pair 33920 (okPart33880 o pay) (Book.pair 33960 (okPart33920 o pay) (okPart33960 o pay))))) (Book.pair 34200 (Book.pair 34080 (Book.pair 34040 (okPart34000 o pay) (okPart34040 o pay)) (Book.pair 34120 (okPart34080 o pay) (Book.pair 34160 (okPart34120 o pay) (okPart34160 o pay)))) (Book.pair 34280 (Book.pair 34240 (okPart34200 o pay) (okPart34240 o pay)) (Book.pair 34320 (okPart34280 o pay) (Book.pair 34360 (okPart34320 o pay) (okPart34360 o pay))))))

end MelissenBridge.Graphs.C8
