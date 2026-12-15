import T.Tab8.Page29600
import T.Tab8.Page29640
import T.Tab8.Page29680
import T.Tab8.Page29720
import T.Tab8.Page29760
import T.Tab8.Page29800
import T.Tab8.Page29840
import T.Tab8.Page29880
import T.Tab8.Page29920
import T.Tab8.Page29960
import T.Tab8.Page30000
import T.Tab8.Page30040
import T.Tab8.Page30080
import T.Tab8.Page30120
import T.Tab8.Page30160
import T.Tab8.Page30200
import T.Tab8.Page30240
import T.Tab8.Page30280
import T.Tab8.Page30320
import T.Tab8.Page30360

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub29600 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub29600.done (Solved 8 T B) :=
  (Book.pair 30000 (Book.pair 29800 (Book.pair 29680 (Book.pair 29640 (okPart29600 o pay) (okPart29640 o pay)) (Book.pair 29720 (okPart29680 o pay) (Book.pair 29760 (okPart29720 o pay) (okPart29760 o pay)))) (Book.pair 29880 (Book.pair 29840 (okPart29800 o pay) (okPart29840 o pay)) (Book.pair 29920 (okPart29880 o pay) (Book.pair 29960 (okPart29920 o pay) (okPart29960 o pay))))) (Book.pair 30200 (Book.pair 30080 (Book.pair 30040 (okPart30000 o pay) (okPart30040 o pay)) (Book.pair 30120 (okPart30080 o pay) (Book.pair 30160 (okPart30120 o pay) (okPart30160 o pay)))) (Book.pair 30280 (Book.pair 30240 (okPart30200 o pay) (okPart30240 o pay)) (Book.pair 30320 (okPart30280 o pay) (Book.pair 30360 (okPart30320 o pay) (okPart30360 o pay))))))

end MelissenBridge.Graphs.C8
