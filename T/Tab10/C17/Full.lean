import T.Tab10.C17.Book
import T.Tab10.C17.Bundle1114112
import T.Tab10.C17.Bundle1114804
import T.Tab10.C17.Bundle1115707
import T.Tab10.C17.Bundle1116484
import T.Tab10.C17.Bundle1117189
import T.Tab10.C17.Bundle1117915
import T.Tab10.C17.Bundle1118744
import T.Tab10.C17.Bundle1119548
import T.Tab10.C17.Bundle1120386
import T.Tab10.C17.Bundle1121066
import T.Tab10.C17.Bundle1121972

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter17 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : chapter17.done (Solved 10 T B) :=
  (Book.pair 1117915 (Book.pair 1115707 (Book.pair 1114804 (okSub1114112 o pay) (okSub1114804 o pay)) (Book.pair 1116484 (okSub1115707 o pay) (Book.pair 1117189 (okSub1116484 o pay) (okSub1117189 o pay)))) (Book.pair 1120386 (Book.pair 1118744 (okSub1117915 o pay) (Book.pair 1119548 (okSub1118744 o pay) (okSub1119548 o pay))) (Book.pair 1121066 (okSub1120386 o pay) (Book.pair 1121972 (okSub1121066 o pay) (okSub1121972 o pay)))))

end MelissenBridge.Graphs.C10
