import T.Tab10.C15.Page983810
import T.Tab10.C15.Page983862
import T.Tab10.C15.Page983915
import T.Tab10.C15.Page983965
import T.Tab10.C15.Page984023
import T.Tab10.C15.Page984076
import T.Tab10.C15.Page984129
import T.Tab10.C15.Page984186
import T.Tab10.C15.Page984241
import T.Tab10.C15.Page984275
import T.Tab10.C15.Page984291
import T.Tab10.C15.Page984327
import T.Tab10.C15.Page984364
import T.Tab10.C15.Page984406
import T.Tab10.C15.Page984450
import T.Tab10.C15.Page984491

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub983810 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub983810.done (Solved 10 T B) :=
  (Book.pair 984241 (Book.pair 984023 (Book.pair 983915 (Book.pair 983862 (okPart983810 o pay) (okPart983862 o pay)) (Book.pair 983965 (okPart983915 o pay) (okPart983965 o pay))) (Book.pair 984129 (Book.pair 984076 (okPart984023 o pay) (okPart984076 o pay)) (Book.pair 984186 (okPart984129 o pay) (okPart984186 o pay)))) (Book.pair 984364 (Book.pair 984291 (Book.pair 984275 (okPart984241 o pay) (okPart984275 o pay)) (Book.pair 984327 (okPart984291 o pay) (okPart984327 o pay))) (Book.pair 984450 (Book.pair 984406 (okPart984364 o pay) (okPart984406 o pay)) (Book.pair 984491 (okPart984450 o pay) (okPart984491 o pay)))))

end MelissenBridge.Graphs.C10
