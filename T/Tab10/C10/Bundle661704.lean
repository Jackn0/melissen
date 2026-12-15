import T.Tab10.C10.Page661704
import T.Tab10.C10.Page661755
import T.Tab10.C10.Page661794
import T.Tab10.C10.Page661836
import T.Tab10.C10.Page661893
import T.Tab10.C10.Page661953
import T.Tab10.C10.Page662001
import T.Tab10.C10.Page662053
import T.Tab10.C10.Page662107
import T.Tab10.C10.Page662158
import T.Tab10.C10.Page662225
import T.Tab10.C10.Page662280
import T.Tab10.C10.Page662327
import T.Tab10.C10.Page662353
import T.Tab10.C10.Page662391
import T.Tab10.C10.Page662421

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub661704 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub661704.done (Solved 10 T B) :=
  (Book.pair 662107 (Book.pair 661893 (Book.pair 661794 (Book.pair 661755 (okPart661704 o pay) (okPart661755 o pay)) (Book.pair 661836 (okPart661794 o pay) (okPart661836 o pay))) (Book.pair 662001 (Book.pair 661953 (okPart661893 o pay) (okPart661953 o pay)) (Book.pair 662053 (okPart662001 o pay) (okPart662053 o pay)))) (Book.pair 662327 (Book.pair 662225 (Book.pair 662158 (okPart662107 o pay) (okPart662158 o pay)) (Book.pair 662280 (okPart662225 o pay) (okPart662280 o pay))) (Book.pair 662391 (Book.pair 662353 (okPart662327 o pay) (okPart662353 o pay)) (Book.pair 662421 (okPart662391 o pay) (okPart662421 o pay)))))

end MelissenBridge.Graphs.C10
