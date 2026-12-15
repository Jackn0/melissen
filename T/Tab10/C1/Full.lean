import T.Tab10.C1.Book
import T.Tab10.C1.Bundle65536
import T.Tab10.C1.Bundle66352
import T.Tab10.C1.Bundle67341
import T.Tab10.C1.Bundle68406
import T.Tab10.C1.Bundle69371
import T.Tab10.C1.Bundle70225
import T.Tab10.C1.Bundle71220
import T.Tab10.C1.Bundle72110
import T.Tab10.C1.Bundle73028
import T.Tab10.C1.Bundle73910

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter1 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : chapter1.done (Solved 10 T B) :=
  (Book.pair 70225 (Book.pair 67341 (Book.pair 66352 (okSub65536 o pay) (okSub66352 o pay)) (Book.pair 68406 (okSub67341 o pay) (Book.pair 69371 (okSub68406 o pay) (okSub69371 o pay)))) (Book.pair 72110 (Book.pair 71220 (okSub70225 o pay) (okSub71220 o pay)) (Book.pair 73028 (okSub72110 o pay) (Book.pair 73910 (okSub73028 o pay) (okSub73910 o pay)))))

end MelissenBridge.Graphs.C10
