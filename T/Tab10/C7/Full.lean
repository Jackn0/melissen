import T.Tab10.C7.Book
import T.Tab10.C7.Bundle458752
import T.Tab10.C7.Bundle459520
import T.Tab10.C7.Bundle460303
import T.Tab10.C7.Bundle461122
import T.Tab10.C7.Bundle462136
import T.Tab10.C7.Bundle462808
import T.Tab10.C7.Bundle463485
import T.Tab10.C7.Bundle464329
import T.Tab10.C7.Bundle465170
import T.Tab10.C7.Bundle465958
import T.Tab10.C7.Bundle466772
import T.Tab10.C7.Bundle467508
import T.Tab10.C7.Bundle468218
import T.Tab10.C7.Bundle469018
import T.Tab10.C7.Bundle469954

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter7 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : chapter7.done (Solved 10 T B) :=
  (Book.pair 464329 (Book.pair 461122 (Book.pair 459520 (okSub458752 o pay) (Book.pair 460303 (okSub459520 o pay) (okSub460303 o pay))) (Book.pair 462808 (Book.pair 462136 (okSub461122 o pay) (okSub462136 o pay)) (Book.pair 463485 (okSub462808 o pay) (okSub463485 o pay)))) (Book.pair 467508 (Book.pair 465958 (Book.pair 465170 (okSub464329 o pay) (okSub465170 o pay)) (Book.pair 466772 (okSub465958 o pay) (okSub466772 o pay))) (Book.pair 469018 (Book.pair 468218 (okSub467508 o pay) (okSub468218 o pay)) (Book.pair 469954 (okSub469018 o pay) (okSub469954 o pay)))))

end MelissenBridge.Graphs.C10
