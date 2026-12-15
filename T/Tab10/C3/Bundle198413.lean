import T.Tab10.C3.Page198413
import T.Tab10.C3.Page198500
import T.Tab10.C3.Page198560
import T.Tab10.C3.Page198615
import T.Tab10.C3.Page198670
import T.Tab10.C3.Page198721
import T.Tab10.C3.Page198769
import T.Tab10.C3.Page198829
import T.Tab10.C3.Page198894
import T.Tab10.C3.Page198950
import T.Tab10.C3.Page199005
import T.Tab10.C3.Page199065
import T.Tab10.C3.Page199115
import T.Tab10.C3.Page199160
import T.Tab10.C3.Page199213
import T.Tab10.C3.Page199273

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub198413 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub198413.done (Solved 10 T B) :=
  (Book.pair 198894 (Book.pair 198670 (Book.pair 198560 (Book.pair 198500 (okPart198413 o pay) (okPart198500 o pay)) (Book.pair 198615 (okPart198560 o pay) (okPart198615 o pay))) (Book.pair 198769 (Book.pair 198721 (okPart198670 o pay) (okPart198721 o pay)) (Book.pair 198829 (okPart198769 o pay) (okPart198829 o pay)))) (Book.pair 199115 (Book.pair 199005 (Book.pair 198950 (okPart198894 o pay) (okPart198950 o pay)) (Book.pair 199065 (okPart199005 o pay) (okPart199065 o pay))) (Book.pair 199213 (Book.pair 199160 (okPart199115 o pay) (okPart199160 o pay)) (Book.pair 199273 (okPart199213 o pay) (okPart199273 o pay)))))

end MelissenBridge.Graphs.C10
