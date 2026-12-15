import T.Tab10.C11.Page724540
import T.Tab10.C11.Page724608
import T.Tab10.C11.Page724672
import T.Tab10.C11.Page724729
import T.Tab10.C11.Page724776
import T.Tab10.C11.Page724829
import T.Tab10.C11.Page724883
import T.Tab10.C11.Page724938
import T.Tab10.C11.Page725009
import T.Tab10.C11.Page725075
import T.Tab10.C11.Page725111
import T.Tab10.C11.Page725143
import T.Tab10.C11.Page725174
import T.Tab10.C11.Page725220
import T.Tab10.C11.Page725262
import T.Tab10.C11.Page725309

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub724540 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub724540.done (Solved 10 T B) :=
  (Book.pair 725009 (Book.pair 724776 (Book.pair 724672 (Book.pair 724608 (okPart724540 o pay) (okPart724608 o pay)) (Book.pair 724729 (okPart724672 o pay) (okPart724729 o pay))) (Book.pair 724883 (Book.pair 724829 (okPart724776 o pay) (okPart724829 o pay)) (Book.pair 724938 (okPart724883 o pay) (okPart724938 o pay)))) (Book.pair 725174 (Book.pair 725111 (Book.pair 725075 (okPart725009 o pay) (okPart725075 o pay)) (Book.pair 725143 (okPart725111 o pay) (okPart725143 o pay))) (Book.pair 725262 (Book.pair 725220 (okPart725174 o pay) (okPart725220 o pay)) (Book.pair 725309 (okPart725262 o pay) (okPart725309 o pay)))))

end MelissenBridge.Graphs.C10
