import T.Tab10.C3.Page197494
import T.Tab10.C3.Page197558
import T.Tab10.C3.Page197612
import T.Tab10.C3.Page197675
import T.Tab10.C3.Page197743
import T.Tab10.C3.Page197807
import T.Tab10.C3.Page197854
import T.Tab10.C3.Page197894
import T.Tab10.C3.Page197957
import T.Tab10.C3.Page198005
import T.Tab10.C3.Page198070
import T.Tab10.C3.Page198132
import T.Tab10.C3.Page198185
import T.Tab10.C3.Page198233
import T.Tab10.C3.Page198300
import T.Tab10.C3.Page198355

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub197494 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub197494.done (Solved 10 T B) :=
  (Book.pair 197957 (Book.pair 197743 (Book.pair 197612 (Book.pair 197558 (okPart197494 o pay) (okPart197558 o pay)) (Book.pair 197675 (okPart197612 o pay) (okPart197675 o pay))) (Book.pair 197854 (Book.pair 197807 (okPart197743 o pay) (okPart197807 o pay)) (Book.pair 197894 (okPart197854 o pay) (okPart197894 o pay)))) (Book.pair 198185 (Book.pair 198070 (Book.pair 198005 (okPart197957 o pay) (okPart198005 o pay)) (Book.pair 198132 (okPart198070 o pay) (okPart198132 o pay))) (Book.pair 198300 (Book.pair 198233 (okPart198185 o pay) (okPart198233 o pay)) (Book.pair 198355 (okPart198300 o pay) (okPart198355 o pay)))))

end MelissenBridge.Graphs.C10
