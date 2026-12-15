import T.Tab10.C8.Page533670
import T.Tab10.C8.Page533721
import T.Tab10.C8.Page533774
import T.Tab10.C8.Page533824
import T.Tab10.C8.Page533877
import T.Tab10.C8.Page533924
import T.Tab10.C8.Page533950
import T.Tab10.C8.Page533992
import T.Tab10.C8.Page534036
import T.Tab10.C8.Page534088
import T.Tab10.C8.Page534149
import T.Tab10.C8.Page534213
import T.Tab10.C8.Page534267
import T.Tab10.C8.Page534314
import T.Tab10.C8.Page534376
import T.Tab10.C8.Page534430

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub533670 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub533670.done (Solved 10 T B) :=
  (Book.pair 534036 (Book.pair 533877 (Book.pair 533774 (Book.pair 533721 (okPart533670 o pay) (okPart533721 o pay)) (Book.pair 533824 (okPart533774 o pay) (okPart533824 o pay))) (Book.pair 533950 (Book.pair 533924 (okPart533877 o pay) (okPart533924 o pay)) (Book.pair 533992 (okPart533950 o pay) (okPart533992 o pay)))) (Book.pair 534267 (Book.pair 534149 (Book.pair 534088 (okPart534036 o pay) (okPart534088 o pay)) (Book.pair 534213 (okPart534149 o pay) (okPart534213 o pay))) (Book.pair 534376 (Book.pair 534314 (okPart534267 o pay) (okPart534314 o pay)) (Book.pair 534430 (okPart534376 o pay) (okPart534430 o pay)))))

end MelissenBridge.Graphs.C10
