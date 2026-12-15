import T.Tab10.C12.Page792101
import T.Tab10.C12.Page792150
import T.Tab10.C12.Page792203
import T.Tab10.C12.Page792250
import T.Tab10.C12.Page792296
import T.Tab10.C12.Page792340
import T.Tab10.C12.Page792386
import T.Tab10.C12.Page792428
import T.Tab10.C12.Page792477
import T.Tab10.C12.Page792520
import T.Tab10.C12.Page792557
import T.Tab10.C12.Page792619
import T.Tab10.C12.Page792682
import T.Tab10.C12.Page792740
import T.Tab10.C12.Page792797
import T.Tab10.C12.Page792842

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub792101 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub792101.done (Solved 10 T B) :=
  (Book.pair 792477 (Book.pair 792296 (Book.pair 792203 (Book.pair 792150 (okPart792101 o pay) (okPart792150 o pay)) (Book.pair 792250 (okPart792203 o pay) (okPart792250 o pay))) (Book.pair 792386 (Book.pair 792340 (okPart792296 o pay) (okPart792340 o pay)) (Book.pair 792428 (okPart792386 o pay) (okPart792428 o pay)))) (Book.pair 792682 (Book.pair 792557 (Book.pair 792520 (okPart792477 o pay) (okPart792520 o pay)) (Book.pair 792619 (okPart792557 o pay) (okPart792619 o pay))) (Book.pair 792797 (Book.pair 792740 (okPart792682 o pay) (okPart792740 o pay)) (Book.pair 792842 (okPart792797 o pay) (okPart792842 o pay)))))

end MelissenBridge.Graphs.C10
