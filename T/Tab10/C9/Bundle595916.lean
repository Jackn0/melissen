import T.Tab10.C9.Page595916
import T.Tab10.C9.Page595971
import T.Tab10.C9.Page596021
import T.Tab10.C9.Page596077
import T.Tab10.C9.Page596137
import T.Tab10.C9.Page596191
import T.Tab10.C9.Page596231
import T.Tab10.C9.Page596280
import T.Tab10.C9.Page596343
import T.Tab10.C9.Page596393
import T.Tab10.C9.Page596438
import T.Tab10.C9.Page596490
import T.Tab10.C9.Page596556
import T.Tab10.C9.Page596624
import T.Tab10.C9.Page596697
import T.Tab10.C9.Page596756

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub595916 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub595916.done (Solved 10 T B) :=
  (Book.pair 596343 (Book.pair 596137 (Book.pair 596021 (Book.pair 595971 (okPart595916 o pay) (okPart595971 o pay)) (Book.pair 596077 (okPart596021 o pay) (okPart596077 o pay))) (Book.pair 596231 (Book.pair 596191 (okPart596137 o pay) (okPart596191 o pay)) (Book.pair 596280 (okPart596231 o pay) (okPart596280 o pay)))) (Book.pair 596556 (Book.pair 596438 (Book.pair 596393 (okPart596343 o pay) (okPart596393 o pay)) (Book.pair 596490 (okPart596438 o pay) (okPart596490 o pay))) (Book.pair 596697 (Book.pair 596624 (okPart596556 o pay) (okPart596624 o pay)) (Book.pair 596756 (okPart596697 o pay) (okPart596756 o pay)))))

end MelissenBridge.Graphs.C10
