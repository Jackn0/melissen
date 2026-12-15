import T.Tab10.C15.Page986202
import T.Tab10.C15.Page986239
import T.Tab10.C15.Page986282
import T.Tab10.C15.Page986330
import T.Tab10.C15.Page986386
import T.Tab10.C15.Page986443
import T.Tab10.C15.Page986495
import T.Tab10.C15.Page986551
import T.Tab10.C15.Page986621
import T.Tab10.C15.Page986674
import T.Tab10.C15.Page986719
import T.Tab10.C15.Page986767
import T.Tab10.C15.Page986815
import T.Tab10.C15.Page986863
import T.Tab10.C15.Page986911
import T.Tab10.C15.Page986970

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub986202 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub986202.done (Solved 10 T B) :=
  (Book.pair 986621 (Book.pair 986386 (Book.pair 986282 (Book.pair 986239 (okPart986202 o pay) (okPart986239 o pay)) (Book.pair 986330 (okPart986282 o pay) (okPart986330 o pay))) (Book.pair 986495 (Book.pair 986443 (okPart986386 o pay) (okPart986443 o pay)) (Book.pair 986551 (okPart986495 o pay) (okPart986551 o pay)))) (Book.pair 986815 (Book.pair 986719 (Book.pair 986674 (okPart986621 o pay) (okPart986674 o pay)) (Book.pair 986767 (okPart986719 o pay) (okPart986767 o pay))) (Book.pair 986911 (Book.pair 986863 (okPart986815 o pay) (okPart986863 o pay)) (Book.pair 986970 (okPart986911 o pay) (okPart986970 o pay)))))

end MelissenBridge.Graphs.C10
