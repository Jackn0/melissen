import T.Tab10.C14.Page926653
import T.Tab10.C14.Page926694
import T.Tab10.C14.Page926744
import T.Tab10.C14.Page926790
import T.Tab10.C14.Page926827
import T.Tab10.C14.Page926862
import T.Tab10.C14.Page926901
import T.Tab10.C14.Page926947
import T.Tab10.C14.Page926988
import T.Tab10.C14.Page927016
import T.Tab10.C14.Page927057
import T.Tab10.C14.Page927101
import T.Tab10.C14.Page927149
import T.Tab10.C14.Page927203
import T.Tab10.C14.Page927254

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub926653 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub926653.done (Solved 10 T B) :=
  (Book.pair 926947 (Book.pair 926790 (Book.pair 926694 (okPart926653 o pay) (Book.pair 926744 (okPart926694 o pay) (okPart926744 o pay))) (Book.pair 926862 (Book.pair 926827 (okPart926790 o pay) (okPart926827 o pay)) (Book.pair 926901 (okPart926862 o pay) (okPart926901 o pay)))) (Book.pair 927101 (Book.pair 927016 (Book.pair 926988 (okPart926947 o pay) (okPart926988 o pay)) (Book.pair 927057 (okPart927016 o pay) (okPart927057 o pay))) (Book.pair 927203 (Book.pair 927149 (okPart927101 o pay) (okPart927149 o pay)) (Book.pair 927254 (okPart927203 o pay) (okPart927254 o pay)))))

end MelissenBridge.Graphs.C10
