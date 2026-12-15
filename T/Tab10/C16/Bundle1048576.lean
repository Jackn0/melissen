import T.Tab10.C16.Page1048576
import T.Tab10.C16.Page1048672
import T.Tab10.C16.Page1048755
import T.Tab10.C16.Page1048819
import T.Tab10.C16.Page1048870
import T.Tab10.C16.Page1048935
import T.Tab10.C16.Page1048987
import T.Tab10.C16.Page1049054
import T.Tab10.C16.Page1049137
import T.Tab10.C16.Page1049192
import T.Tab10.C16.Page1049239
import T.Tab10.C16.Page1049276
import T.Tab10.C16.Page1049340
import T.Tab10.C16.Page1049399
import T.Tab10.C16.Page1049447
import T.Tab10.C16.Page1049492

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub1048576 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub1048576.done (Solved 10 T B) :=
  (Book.pair 1049137 (Book.pair 1048870 (Book.pair 1048755 (Book.pair 1048672 (okPart1048576 o pay) (okPart1048672 o pay)) (Book.pair 1048819 (okPart1048755 o pay) (okPart1048819 o pay))) (Book.pair 1048987 (Book.pair 1048935 (okPart1048870 o pay) (okPart1048935 o pay)) (Book.pair 1049054 (okPart1048987 o pay) (okPart1049054 o pay)))) (Book.pair 1049340 (Book.pair 1049239 (Book.pair 1049192 (okPart1049137 o pay) (okPart1049192 o pay)) (Book.pair 1049276 (okPart1049239 o pay) (okPart1049276 o pay))) (Book.pair 1049447 (Book.pair 1049399 (okPart1049340 o pay) (okPart1049399 o pay)) (Book.pair 1049492 (okPart1049447 o pay) (okPart1049492 o pay)))))

end MelissenBridge.Graphs.C10
