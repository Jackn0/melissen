import T.Tab10.C14.Page917504
import T.Tab10.C14.Page917558
import T.Tab10.C14.Page917606
import T.Tab10.C14.Page917651
import T.Tab10.C14.Page917690
import T.Tab10.C14.Page917735
import T.Tab10.C14.Page917767
import T.Tab10.C14.Page917805
import T.Tab10.C14.Page917846
import T.Tab10.C14.Page917888
import T.Tab10.C14.Page917927
import T.Tab10.C14.Page917955
import T.Tab10.C14.Page917981
import T.Tab10.C14.Page918021
import T.Tab10.C14.Page918062
import T.Tab10.C14.Page918106

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub917504 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub917504.done (Solved 10 T B) :=
  (Book.pair 917846 (Book.pair 917690 (Book.pair 917606 (Book.pair 917558 (okPart917504 o pay) (okPart917558 o pay)) (Book.pair 917651 (okPart917606 o pay) (okPart917651 o pay))) (Book.pair 917767 (Book.pair 917735 (okPart917690 o pay) (okPart917735 o pay)) (Book.pair 917805 (okPart917767 o pay) (okPart917805 o pay)))) (Book.pair 917981 (Book.pair 917927 (Book.pair 917888 (okPart917846 o pay) (okPart917888 o pay)) (Book.pair 917955 (okPart917927 o pay) (okPart917955 o pay))) (Book.pair 918062 (Book.pair 918021 (okPart917981 o pay) (okPart918021 o pay)) (Book.pair 918106 (okPart918062 o pay) (okPart918106 o pay)))))

end MelissenBridge.Graphs.C10
