import T.Tab10.C2.Book
import T.Tab10.C2.Bundle131072
import T.Tab10.C2.Bundle131965
import T.Tab10.C2.Bundle132883
import T.Tab10.C2.Bundle133831
import T.Tab10.C2.Bundle134743
import T.Tab10.C2.Bundle135546
import T.Tab10.C2.Bundle136532
import T.Tab10.C2.Bundle137576
import T.Tab10.C2.Bundle138315
import T.Tab10.C2.Bundle139341
import T.Tab10.C2.Bundle140160

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter2 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : chapter2.done (Solved 10 T B) :=
  (Book.pair 135546 (Book.pair 132883 (Book.pair 131965 (okSub131072 o pay) (okSub131965 o pay)) (Book.pair 133831 (okSub132883 o pay) (Book.pair 134743 (okSub133831 o pay) (okSub134743 o pay)))) (Book.pair 138315 (Book.pair 136532 (okSub135546 o pay) (Book.pair 137576 (okSub136532 o pay) (okSub137576 o pay))) (Book.pair 139341 (okSub138315 o pay) (Book.pair 140160 (okSub139341 o pay) (okSub140160 o pay)))))

end MelissenBridge.Graphs.C10
