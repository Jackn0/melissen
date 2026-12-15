import T.Tab10.C14.Page921322
import T.Tab10.C14.Page921355
import T.Tab10.C14.Page921388
import T.Tab10.C14.Page921428
import T.Tab10.C14.Page921457
import T.Tab10.C14.Page921497
import T.Tab10.C14.Page921548
import T.Tab10.C14.Page921592
import T.Tab10.C14.Page921639
import T.Tab10.C14.Page921692
import T.Tab10.C14.Page921732
import T.Tab10.C14.Page921765
import T.Tab10.C14.Page921817
import T.Tab10.C14.Page921863
import T.Tab10.C14.Page921928
import T.Tab10.C14.Page921971

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub921322 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub921322.done (Solved 10 T B) :=
  (Book.pair 921639 (Book.pair 921457 (Book.pair 921388 (Book.pair 921355 (okPart921322 o pay) (okPart921355 o pay)) (Book.pair 921428 (okPart921388 o pay) (okPart921428 o pay))) (Book.pair 921548 (Book.pair 921497 (okPart921457 o pay) (okPart921497 o pay)) (Book.pair 921592 (okPart921548 o pay) (okPart921592 o pay)))) (Book.pair 921817 (Book.pair 921732 (Book.pair 921692 (okPart921639 o pay) (okPart921692 o pay)) (Book.pair 921765 (okPart921732 o pay) (okPart921765 o pay))) (Book.pair 921928 (Book.pair 921863 (okPart921817 o pay) (okPart921863 o pay)) (Book.pair 921971 (okPart921928 o pay) (okPart921971 o pay)))))

end MelissenBridge.Graphs.C10
