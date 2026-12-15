import T.Tab10.C9.Page589824
import T.Tab10.C9.Page589872
import T.Tab10.C9.Page589930
import T.Tab10.C9.Page589986
import T.Tab10.C9.Page590025
import T.Tab10.C9.Page590075
import T.Tab10.C9.Page590122
import T.Tab10.C9.Page590174
import T.Tab10.C9.Page590227
import T.Tab10.C9.Page590296
import T.Tab10.C9.Page590354
import T.Tab10.C9.Page590407
import T.Tab10.C9.Page590469
import T.Tab10.C9.Page590529
import T.Tab10.C9.Page590574
import T.Tab10.C9.Page590609

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub589824 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub589824.done (Solved 10 T B) :=
  (Book.pair 590227 (Book.pair 590025 (Book.pair 589930 (Book.pair 589872 (okPart589824 o pay) (okPart589872 o pay)) (Book.pair 589986 (okPart589930 o pay) (okPart589986 o pay))) (Book.pair 590122 (Book.pair 590075 (okPart590025 o pay) (okPart590075 o pay)) (Book.pair 590174 (okPart590122 o pay) (okPart590174 o pay)))) (Book.pair 590469 (Book.pair 590354 (Book.pair 590296 (okPart590227 o pay) (okPart590296 o pay)) (Book.pair 590407 (okPart590354 o pay) (okPart590407 o pay))) (Book.pair 590574 (Book.pair 590529 (okPart590469 o pay) (okPart590529 o pay)) (Book.pair 590609 (okPart590574 o pay) (okPart590609 o pay)))))

end MelissenBridge.Graphs.C10
