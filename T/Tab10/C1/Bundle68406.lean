import T.Tab10.C1.Page68406
import T.Tab10.C1.Page68471
import T.Tab10.C1.Page68531
import T.Tab10.C1.Page68591
import T.Tab10.C1.Page68647
import T.Tab10.C1.Page68710
import T.Tab10.C1.Page68770
import T.Tab10.C1.Page68841
import T.Tab10.C1.Page68913
import T.Tab10.C1.Page68972
import T.Tab10.C1.Page69022
import T.Tab10.C1.Page69075
import T.Tab10.C1.Page69130
import T.Tab10.C1.Page69190
import T.Tab10.C1.Page69254
import T.Tab10.C1.Page69321

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub68406 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub68406.done (Solved 10 T B) :=
  (Book.pair 68913 (Book.pair 68647 (Book.pair 68531 (Book.pair 68471 (okPart68406 o pay) (okPart68471 o pay)) (Book.pair 68591 (okPart68531 o pay) (okPart68591 o pay))) (Book.pair 68770 (Book.pair 68710 (okPart68647 o pay) (okPart68710 o pay)) (Book.pair 68841 (okPart68770 o pay) (okPart68841 o pay)))) (Book.pair 69130 (Book.pair 69022 (Book.pair 68972 (okPart68913 o pay) (okPart68972 o pay)) (Book.pair 69075 (okPart69022 o pay) (okPart69075 o pay))) (Book.pair 69254 (Book.pair 69190 (okPart69130 o pay) (okPart69190 o pay)) (Book.pair 69321 (okPart69254 o pay) (okPart69321 o pay)))))

end MelissenBridge.Graphs.C10
