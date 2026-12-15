import T.Tab10.C12.Page791430
import T.Tab10.C12.Page791482
import T.Tab10.C12.Page791544
import T.Tab10.C12.Page791594
import T.Tab10.C12.Page791631
import T.Tab10.C12.Page791664
import T.Tab10.C12.Page791705
import T.Tab10.C12.Page791737
import T.Tab10.C12.Page791775
import T.Tab10.C12.Page791807
import T.Tab10.C12.Page791842
import T.Tab10.C12.Page791877
import T.Tab10.C12.Page791918
import T.Tab10.C12.Page791961
import T.Tab10.C12.Page792001
import T.Tab10.C12.Page792055

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub791430 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub791430.done (Solved 10 T B) :=
  (Book.pair 791775 (Book.pair 791631 (Book.pair 791544 (Book.pair 791482 (okPart791430 o pay) (okPart791482 o pay)) (Book.pair 791594 (okPart791544 o pay) (okPart791594 o pay))) (Book.pair 791705 (Book.pair 791664 (okPart791631 o pay) (okPart791664 o pay)) (Book.pair 791737 (okPart791705 o pay) (okPart791737 o pay)))) (Book.pair 791918 (Book.pair 791842 (Book.pair 791807 (okPart791775 o pay) (okPart791807 o pay)) (Book.pair 791877 (okPart791842 o pay) (okPart791877 o pay))) (Book.pair 792001 (Book.pair 791961 (okPart791918 o pay) (okPart791961 o pay)) (Book.pair 792055 (okPart792001 o pay) (okPart792055 o pay)))))

end MelissenBridge.Graphs.C10
