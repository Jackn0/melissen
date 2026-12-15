import T.Tab10.C13.Page859571
import T.Tab10.C13.Page859644
import T.Tab10.C13.Page859696
import T.Tab10.C13.Page859746
import T.Tab10.C13.Page859803
import T.Tab10.C13.Page859871
import T.Tab10.C13.Page859936
import T.Tab10.C13.Page859985
import T.Tab10.C13.Page860040
import T.Tab10.C13.Page860088
import T.Tab10.C13.Page860135
import T.Tab10.C13.Page860200
import T.Tab10.C13.Page860242
import T.Tab10.C13.Page860338
import T.Tab10.C13.Page860403
import T.Tab10.C13.Page860439

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub859571 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub859571.done (Solved 10 T B) :=
  (Book.pair 860040 (Book.pair 859803 (Book.pair 859696 (Book.pair 859644 (okPart859571 o pay) (okPart859644 o pay)) (Book.pair 859746 (okPart859696 o pay) (okPart859746 o pay))) (Book.pair 859936 (Book.pair 859871 (okPart859803 o pay) (okPart859871 o pay)) (Book.pair 859985 (okPart859936 o pay) (okPart859985 o pay)))) (Book.pair 860242 (Book.pair 860135 (Book.pair 860088 (okPart860040 o pay) (okPart860088 o pay)) (Book.pair 860200 (okPart860135 o pay) (okPart860200 o pay))) (Book.pair 860403 (Book.pair 860338 (okPart860242 o pay) (okPart860338 o pay)) (Book.pair 860439 (okPart860403 o pay) (okPart860439 o pay)))))

end MelissenBridge.Graphs.C10
