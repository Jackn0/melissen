import T.Tab10.C7.Page463485
import T.Tab10.C7.Page463534
import T.Tab10.C7.Page463598
import T.Tab10.C7.Page463663
import T.Tab10.C7.Page463713
import T.Tab10.C7.Page463773
import T.Tab10.C7.Page463833
import T.Tab10.C7.Page463897
import T.Tab10.C7.Page463932
import T.Tab10.C7.Page463977
import T.Tab10.C7.Page464029
import T.Tab10.C7.Page464087
import T.Tab10.C7.Page464136
import T.Tab10.C7.Page464191
import T.Tab10.C7.Page464238
import T.Tab10.C7.Page464289

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub463485 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub463485.done (Solved 10 T B) :=
  (Book.pair 463932 (Book.pair 463713 (Book.pair 463598 (Book.pair 463534 (okPart463485 o pay) (okPart463534 o pay)) (Book.pair 463663 (okPart463598 o pay) (okPart463663 o pay))) (Book.pair 463833 (Book.pair 463773 (okPart463713 o pay) (okPart463773 o pay)) (Book.pair 463897 (okPart463833 o pay) (okPart463897 o pay)))) (Book.pair 464136 (Book.pair 464029 (Book.pair 463977 (okPart463932 o pay) (okPart463977 o pay)) (Book.pair 464087 (okPart464029 o pay) (okPart464087 o pay))) (Book.pair 464238 (Book.pair 464191 (okPart464136 o pay) (okPart464191 o pay)) (Book.pair 464289 (okPart464238 o pay) (okPart464289 o pay)))))

end MelissenBridge.Graphs.C10
