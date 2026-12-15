import T.Tab10.C12.Page786432
import T.Tab10.C12.Page786489
import T.Tab10.C12.Page786536
import T.Tab10.C12.Page786586
import T.Tab10.C12.Page786639
import T.Tab10.C12.Page786696
import T.Tab10.C12.Page786745
import T.Tab10.C12.Page786791
import T.Tab10.C12.Page786829
import T.Tab10.C12.Page786884
import T.Tab10.C12.Page786929
import T.Tab10.C12.Page786971
import T.Tab10.C12.Page787015
import T.Tab10.C12.Page787043
import T.Tab10.C12.Page787103
import T.Tab10.C12.Page787165

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub786432 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub786432.done (Solved 10 T B) :=
  (Book.pair 786829 (Book.pair 786639 (Book.pair 786536 (Book.pair 786489 (okPart786432 o pay) (okPart786489 o pay)) (Book.pair 786586 (okPart786536 o pay) (okPart786586 o pay))) (Book.pair 786745 (Book.pair 786696 (okPart786639 o pay) (okPart786696 o pay)) (Book.pair 786791 (okPart786745 o pay) (okPart786791 o pay)))) (Book.pair 787015 (Book.pair 786929 (Book.pair 786884 (okPart786829 o pay) (okPart786884 o pay)) (Book.pair 786971 (okPart786929 o pay) (okPart786971 o pay))) (Book.pair 787103 (Book.pair 787043 (okPart787015 o pay) (okPart787043 o pay)) (Book.pair 787165 (okPart787103 o pay) (okPart787165 o pay)))))

end MelissenBridge.Graphs.C10
