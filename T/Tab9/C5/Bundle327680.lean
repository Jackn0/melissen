import T.Tab9.C5.Page327680
import T.Tab9.C5.Page327719
import T.Tab9.C5.Page327755
import T.Tab9.C5.Page327802
import T.Tab9.C5.Page327838
import T.Tab9.C5.Page327878
import T.Tab9.C5.Page327918
import T.Tab9.C5.Page327973
import T.Tab9.C5.Page328015
import T.Tab9.C5.Page328061
import T.Tab9.C5.Page328101
import T.Tab9.C5.Page328153
import T.Tab9.C5.Page328204
import T.Tab9.C5.Page328251
import T.Tab9.C5.Page328291
import T.Tab9.C5.Page328335

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub327680 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub327680.done (Solved 9 T B) :=
  (Book.pair 328015 (Book.pair 327838 (Book.pair 327755 (Book.pair 327719 (okPart327680 o pay) (okPart327719 o pay)) (Book.pair 327802 (okPart327755 o pay) (okPart327802 o pay))) (Book.pair 327918 (Book.pair 327878 (okPart327838 o pay) (okPart327878 o pay)) (Book.pair 327973 (okPart327918 o pay) (okPart327973 o pay)))) (Book.pair 328204 (Book.pair 328101 (Book.pair 328061 (okPart328015 o pay) (okPart328061 o pay)) (Book.pair 328153 (okPart328101 o pay) (okPart328153 o pay))) (Book.pair 328291 (Book.pair 328251 (okPart328204 o pay) (okPart328251 o pay)) (Book.pair 328335 (okPart328291 o pay) (okPart328335 o pay)))))

end MelissenBridge.Graphs.C9
