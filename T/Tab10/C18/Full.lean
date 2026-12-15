import T.Tab10.C18.Book
import T.Tab10.C18.Bundle1179648
import T.Tab10.C18.Bundle1180363
import T.Tab10.C18.Bundle1180821
import T.Tab10.C18.Bundle1181424
import T.Tab10.C18.Bundle1182012
import T.Tab10.C18.Bundle1182792
import T.Tab10.C18.Bundle1183416
import T.Tab10.C18.Bundle1183957
import T.Tab10.C18.Bundle1184773
import T.Tab10.C18.Bundle1185472
import T.Tab10.C18.Bundle1186189

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter18 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : chapter18.done (Solved 10 T B) :=
  (Book.pair 1182792 (Book.pair 1180821 (Book.pair 1180363 (okSub1179648 o pay) (okSub1180363 o pay)) (Book.pair 1181424 (okSub1180821 o pay) (Book.pair 1182012 (okSub1181424 o pay) (okSub1182012 o pay)))) (Book.pair 1184773 (Book.pair 1183416 (okSub1182792 o pay) (Book.pair 1183957 (okSub1183416 o pay) (okSub1183957 o pay))) (Book.pair 1185472 (okSub1184773 o pay) (Book.pair 1186189 (okSub1185472 o pay) (okSub1186189 o pay)))))

end MelissenBridge.Graphs.C10
