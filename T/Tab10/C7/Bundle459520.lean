import T.Tab10.C7.Page459520
import T.Tab10.C7.Page459564
import T.Tab10.C7.Page459626
import T.Tab10.C7.Page459688
import T.Tab10.C7.Page459752
import T.Tab10.C7.Page459800
import T.Tab10.C7.Page459866
import T.Tab10.C7.Page459916
import T.Tab10.C7.Page459971
import T.Tab10.C7.Page460020
import T.Tab10.C7.Page460069
import T.Tab10.C7.Page460104
import T.Tab10.C7.Page460132
import T.Tab10.C7.Page460165
import T.Tab10.C7.Page460205
import T.Tab10.C7.Page460247

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub459520 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub459520.done (Solved 10 T B) :=
  (Book.pair 459971 (Book.pair 459752 (Book.pair 459626 (Book.pair 459564 (okPart459520 o pay) (okPart459564 o pay)) (Book.pair 459688 (okPart459626 o pay) (okPart459688 o pay))) (Book.pair 459866 (Book.pair 459800 (okPart459752 o pay) (okPart459800 o pay)) (Book.pair 459916 (okPart459866 o pay) (okPart459916 o pay)))) (Book.pair 460132 (Book.pair 460069 (Book.pair 460020 (okPart459971 o pay) (okPart460020 o pay)) (Book.pair 460104 (okPart460069 o pay) (okPart460104 o pay))) (Book.pair 460205 (Book.pair 460165 (okPart460132 o pay) (okPart460165 o pay)) (Book.pair 460247 (okPart460205 o pay) (okPart460247 o pay)))))

end MelissenBridge.Graphs.C10
