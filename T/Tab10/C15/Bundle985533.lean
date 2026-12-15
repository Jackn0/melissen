import T.Tab10.C15.Page985533
import T.Tab10.C15.Page985581
import T.Tab10.C15.Page985629
import T.Tab10.C15.Page985661
import T.Tab10.C15.Page985689
import T.Tab10.C15.Page985723
import T.Tab10.C15.Page985767
import T.Tab10.C15.Page985793
import T.Tab10.C15.Page985808
import T.Tab10.C15.Page985838
import T.Tab10.C15.Page985884
import T.Tab10.C15.Page985945
import T.Tab10.C15.Page985998
import T.Tab10.C15.Page986046
import T.Tab10.C15.Page986098
import T.Tab10.C15.Page986152

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub985533 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub985533.done (Solved 10 T B) :=
  (Book.pair 985808 (Book.pair 985689 (Book.pair 985629 (Book.pair 985581 (okPart985533 o pay) (okPart985581 o pay)) (Book.pair 985661 (okPart985629 o pay) (okPart985661 o pay))) (Book.pair 985767 (Book.pair 985723 (okPart985689 o pay) (okPart985723 o pay)) (Book.pair 985793 (okPart985767 o pay) (okPart985793 o pay)))) (Book.pair 985998 (Book.pair 985884 (Book.pair 985838 (okPart985808 o pay) (okPart985838 o pay)) (Book.pair 985945 (okPart985884 o pay) (okPart985945 o pay))) (Book.pair 986098 (Book.pair 986046 (okPart985998 o pay) (okPart986046 o pay)) (Book.pair 986152 (okPart986098 o pay) (okPart986152 o pay)))))

end MelissenBridge.Graphs.C10
