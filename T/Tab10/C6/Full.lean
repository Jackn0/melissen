import T.Tab10.C6.Book
import T.Tab10.C6.Bundle393216
import T.Tab10.C6.Bundle394233
import T.Tab10.C6.Bundle395060
import T.Tab10.C6.Bundle395843
import T.Tab10.C6.Bundle396747
import T.Tab10.C6.Bundle397731
import T.Tab10.C6.Bundle398536
import T.Tab10.C6.Bundle399448
import T.Tab10.C6.Bundle400332
import T.Tab10.C6.Bundle401194
import T.Tab10.C6.Bundle401854

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter6 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : chapter6.done (Solved 10 T B) :=
  (Book.pair 397731 (Book.pair 395060 (Book.pair 394233 (okSub393216 o pay) (okSub394233 o pay)) (Book.pair 395843 (okSub395060 o pay) (Book.pair 396747 (okSub395843 o pay) (okSub396747 o pay)))) (Book.pair 400332 (Book.pair 398536 (okSub397731 o pay) (Book.pair 399448 (okSub398536 o pay) (okSub399448 o pay))) (Book.pair 401194 (okSub400332 o pay) (Book.pair 401854 (okSub401194 o pay) (okSub401854 o pay)))))

end MelissenBridge.Graphs.C10
