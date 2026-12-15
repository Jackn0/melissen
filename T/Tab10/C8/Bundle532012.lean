import T.Tab10.C8.Page532012
import T.Tab10.C8.Page532074
import T.Tab10.C8.Page532144
import T.Tab10.C8.Page532188
import T.Tab10.C8.Page532260
import T.Tab10.C8.Page532324
import T.Tab10.C8.Page532372
import T.Tab10.C8.Page532423
import T.Tab10.C8.Page532477
import T.Tab10.C8.Page532526
import T.Tab10.C8.Page532571
import T.Tab10.C8.Page532608
import T.Tab10.C8.Page532629
import T.Tab10.C8.Page532659
import T.Tab10.C8.Page532710
import T.Tab10.C8.Page532790

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub532012 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub532012.done (Solved 10 T B) :=
  (Book.pair 532477 (Book.pair 532260 (Book.pair 532144 (Book.pair 532074 (okPart532012 o pay) (okPart532074 o pay)) (Book.pair 532188 (okPart532144 o pay) (okPart532188 o pay))) (Book.pair 532372 (Book.pair 532324 (okPart532260 o pay) (okPart532324 o pay)) (Book.pair 532423 (okPart532372 o pay) (okPart532423 o pay)))) (Book.pair 532629 (Book.pair 532571 (Book.pair 532526 (okPart532477 o pay) (okPart532526 o pay)) (Book.pair 532608 (okPart532571 o pay) (okPart532608 o pay))) (Book.pair 532710 (Book.pair 532659 (okPart532629 o pay) (okPart532659 o pay)) (Book.pair 532790 (okPart532710 o pay) (okPart532790 o pay)))))

end MelissenBridge.Graphs.C10
