import T.Tab10.C15.Book
import T.Tab10.C15.Bundle983040
import T.Tab10.C15.Bundle983810
import T.Tab10.C15.Bundle984542
import T.Tab10.C15.Bundle984939
import T.Tab10.C15.Bundle985533
import T.Tab10.C15.Bundle986202
import T.Tab10.C15.Bundle987020
import T.Tab10.C15.Bundle987830
import T.Tab10.C15.Bundle988629
import T.Tab10.C15.Bundle989428
import T.Tab10.C15.Bundle990155
import T.Tab10.C15.Bundle990926
import T.Tab10.C15.Bundle991728

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter15 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : chapter15.done (Solved 10 T B) :=
  (Book.pair 987020 (Book.pair 984939 (Book.pair 983810 (okSub983040 o pay) (Book.pair 984542 (okSub983810 o pay) (okSub984542 o pay))) (Book.pair 985533 (okSub984939 o pay) (Book.pair 986202 (okSub985533 o pay) (okSub986202 o pay)))) (Book.pair 989428 (Book.pair 987830 (okSub987020 o pay) (Book.pair 988629 (okSub987830 o pay) (okSub988629 o pay))) (Book.pair 990926 (Book.pair 990155 (okSub989428 o pay) (okSub990155 o pay)) (Book.pair 991728 (okSub990926 o pay) (okSub991728 o pay)))))

end MelissenBridge.Graphs.C10
