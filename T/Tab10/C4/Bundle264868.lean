import T.Tab10.C4.Page264868
import T.Tab10.C4.Page264914
import T.Tab10.C4.Page264966
import T.Tab10.C4.Page265000
import T.Tab10.C4.Page265074
import T.Tab10.C4.Page265144
import T.Tab10.C4.Page265213
import T.Tab10.C4.Page265274
import T.Tab10.C4.Page265333
import T.Tab10.C4.Page265396
import T.Tab10.C4.Page265460
import T.Tab10.C4.Page265521
import T.Tab10.C4.Page265571
import T.Tab10.C4.Page265628
import T.Tab10.C4.Page265693
import T.Tab10.C4.Page265760

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub264868 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub264868.done (Solved 10 T B) :=
  (Book.pair 265333 (Book.pair 265074 (Book.pair 264966 (Book.pair 264914 (okPart264868 o pay) (okPart264914 o pay)) (Book.pair 265000 (okPart264966 o pay) (okPart265000 o pay))) (Book.pair 265213 (Book.pair 265144 (okPart265074 o pay) (okPart265144 o pay)) (Book.pair 265274 (okPart265213 o pay) (okPart265274 o pay)))) (Book.pair 265571 (Book.pair 265460 (Book.pair 265396 (okPart265333 o pay) (okPart265396 o pay)) (Book.pair 265521 (okPart265460 o pay) (okPart265521 o pay))) (Book.pair 265693 (Book.pair 265628 (okPart265571 o pay) (okPart265628 o pay)) (Book.pair 265760 (okPart265693 o pay) (okPart265760 o pay)))))

end MelissenBridge.Graphs.C10
