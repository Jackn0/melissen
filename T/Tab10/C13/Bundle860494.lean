import T.Tab10.C13.Page860494
import T.Tab10.C13.Page860549
import T.Tab10.C13.Page860592
import T.Tab10.C13.Page860649
import T.Tab10.C13.Page860689
import T.Tab10.C13.Page860721
import T.Tab10.C13.Page860778
import T.Tab10.C13.Page860817
import T.Tab10.C13.Page860872

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub860494 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub860494.done (Solved 10 T B) :=
  (Book.pair 860689 (Book.pair 860592 (Book.pair 860549 (okPart860494 o pay) (okPart860549 o pay)) (Book.pair 860649 (okPart860592 o pay) (okPart860649 o pay))) (Book.pair 860778 (Book.pair 860721 (okPart860689 o pay) (okPart860721 o pay)) (Book.pair 860817 (okPart860778 o pay) (Book.pair 860872 (okPart860817 o pay) (okPart860872 o pay)))))

end MelissenBridge.Graphs.C10
