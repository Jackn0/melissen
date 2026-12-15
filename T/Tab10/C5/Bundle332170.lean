import T.Tab10.C5.Page332170
import T.Tab10.C5.Page332240
import T.Tab10.C5.Page332302
import T.Tab10.C5.Page332364
import T.Tab10.C5.Page332428
import T.Tab10.C5.Page332487
import T.Tab10.C5.Page332541
import T.Tab10.C5.Page332598
import T.Tab10.C5.Page332651
import T.Tab10.C5.Page332698
import T.Tab10.C5.Page332758
import T.Tab10.C5.Page332821
import T.Tab10.C5.Page332859
import T.Tab10.C5.Page332911
import T.Tab10.C5.Page332964
import T.Tab10.C5.Page333030

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub332170 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub332170.done (Solved 10 T B) :=
  (Book.pair 332651 (Book.pair 332428 (Book.pair 332302 (Book.pair 332240 (okPart332170 o pay) (okPart332240 o pay)) (Book.pair 332364 (okPart332302 o pay) (okPart332364 o pay))) (Book.pair 332541 (Book.pair 332487 (okPart332428 o pay) (okPart332487 o pay)) (Book.pair 332598 (okPart332541 o pay) (okPart332598 o pay)))) (Book.pair 332859 (Book.pair 332758 (Book.pair 332698 (okPart332651 o pay) (okPart332698 o pay)) (Book.pair 332821 (okPart332758 o pay) (okPart332821 o pay))) (Book.pair 332964 (Book.pair 332911 (okPart332859 o pay) (okPart332911 o pay)) (Book.pair 333030 (okPart332964 o pay) (okPart333030 o pay)))))

end MelissenBridge.Graphs.C10
