import T.Tab9.C8.Page528400
import T.Tab9.C8.Page528443
import T.Tab9.C8.Page528496
import T.Tab9.C8.Page528542
import T.Tab9.C8.Page528584
import T.Tab9.C8.Page528624
import T.Tab9.C8.Page528671
import T.Tab9.C8.Page528695
import T.Tab9.C8.Page528715
import T.Tab9.C8.Page528740
import T.Tab9.C8.Page528768
import T.Tab9.C8.Page528796
import T.Tab9.C8.Page528826
import T.Tab9.C8.Page528877
import T.Tab9.C8.Page528933
import T.Tab9.C8.Page528995

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub528400 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub528400.done (Solved 9 T B) :=
  (Book.pair 528715 (Book.pair 528584 (Book.pair 528496 (Book.pair 528443 (okPart528400 o pay) (okPart528443 o pay)) (Book.pair 528542 (okPart528496 o pay) (okPart528542 o pay))) (Book.pair 528671 (Book.pair 528624 (okPart528584 o pay) (okPart528624 o pay)) (Book.pair 528695 (okPart528671 o pay) (okPart528695 o pay)))) (Book.pair 528826 (Book.pair 528768 (Book.pair 528740 (okPart528715 o pay) (okPart528740 o pay)) (Book.pair 528796 (okPart528768 o pay) (okPart528796 o pay))) (Book.pair 528933 (Book.pair 528877 (okPart528826 o pay) (okPart528877 o pay)) (Book.pair 528995 (okPart528933 o pay) (okPart528995 o pay)))))

end MelissenBridge.Graphs.C9
