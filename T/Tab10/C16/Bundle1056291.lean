import T.Tab10.C16.Page1056291
import T.Tab10.C16.Page1056341
import T.Tab10.C16.Page1056401
import T.Tab10.C16.Page1056455
import T.Tab10.C16.Page1056510
import T.Tab10.C16.Page1056562
import T.Tab10.C16.Page1056586
import T.Tab10.C16.Page1056616
import T.Tab10.C16.Page1056664
import T.Tab10.C16.Page1056704
import T.Tab10.C16.Page1056779
import T.Tab10.C16.Page1056840
import T.Tab10.C16.Page1056896
import T.Tab10.C16.Page1056951
import T.Tab10.C16.Page1056994
import T.Tab10.C16.Page1057030

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub1056291 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub1056291.done (Solved 10 T B) :=
  (Book.pair 1056664 (Book.pair 1056510 (Book.pair 1056401 (Book.pair 1056341 (okPart1056291 o pay) (okPart1056341 o pay)) (Book.pair 1056455 (okPart1056401 o pay) (okPart1056455 o pay))) (Book.pair 1056586 (Book.pair 1056562 (okPart1056510 o pay) (okPart1056562 o pay)) (Book.pair 1056616 (okPart1056586 o pay) (okPart1056616 o pay)))) (Book.pair 1056896 (Book.pair 1056779 (Book.pair 1056704 (okPart1056664 o pay) (okPart1056704 o pay)) (Book.pair 1056840 (okPart1056779 o pay) (okPart1056840 o pay))) (Book.pair 1056994 (Book.pair 1056951 (okPart1056896 o pay) (okPart1056951 o pay)) (Book.pair 1057030 (okPart1056994 o pay) (okPart1057030 o pay)))))

end MelissenBridge.Graphs.C10
