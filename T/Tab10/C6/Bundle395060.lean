import T.Tab10.C6.Page395060
import T.Tab10.C6.Page395113
import T.Tab10.C6.Page395165
import T.Tab10.C6.Page395213
import T.Tab10.C6.Page395262
import T.Tab10.C6.Page395319
import T.Tab10.C6.Page395361
import T.Tab10.C6.Page395404
import T.Tab10.C6.Page395447
import T.Tab10.C6.Page395494
import T.Tab10.C6.Page395543
import T.Tab10.C6.Page395601
import T.Tab10.C6.Page395647
import T.Tab10.C6.Page395705
import T.Tab10.C6.Page395757
import T.Tab10.C6.Page395796

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub395060 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub395060.done (Solved 10 T B) :=
  (Book.pair 395447 (Book.pair 395262 (Book.pair 395165 (Book.pair 395113 (okPart395060 o pay) (okPart395113 o pay)) (Book.pair 395213 (okPart395165 o pay) (okPart395213 o pay))) (Book.pair 395361 (Book.pair 395319 (okPart395262 o pay) (okPart395319 o pay)) (Book.pair 395404 (okPart395361 o pay) (okPart395404 o pay)))) (Book.pair 395647 (Book.pair 395543 (Book.pair 395494 (okPart395447 o pay) (okPart395494 o pay)) (Book.pair 395601 (okPart395543 o pay) (okPart395601 o pay))) (Book.pair 395757 (Book.pair 395705 (okPart395647 o pay) (okPart395705 o pay)) (Book.pair 395796 (okPart395757 o pay) (okPart395796 o pay)))))

end MelissenBridge.Graphs.C10
