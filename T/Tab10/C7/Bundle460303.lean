import T.Tab10.C7.Page460303
import T.Tab10.C7.Page460368
import T.Tab10.C7.Page460417
import T.Tab10.C7.Page460465
import T.Tab10.C7.Page460526
import T.Tab10.C7.Page460583
import T.Tab10.C7.Page460637
import T.Tab10.C7.Page460684
import T.Tab10.C7.Page460746
import T.Tab10.C7.Page460806
import T.Tab10.C7.Page460852
import T.Tab10.C7.Page460895
import T.Tab10.C7.Page460937
import T.Tab10.C7.Page460974
import T.Tab10.C7.Page461012
import T.Tab10.C7.Page461058

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub460303 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub460303.done (Solved 10 T B) :=
  (Book.pair 460746 (Book.pair 460526 (Book.pair 460417 (Book.pair 460368 (okPart460303 o pay) (okPart460368 o pay)) (Book.pair 460465 (okPart460417 o pay) (okPart460465 o pay))) (Book.pair 460637 (Book.pair 460583 (okPart460526 o pay) (okPart460583 o pay)) (Book.pair 460684 (okPart460637 o pay) (okPart460684 o pay)))) (Book.pair 460937 (Book.pair 460852 (Book.pair 460806 (okPart460746 o pay) (okPart460806 o pay)) (Book.pair 460895 (okPart460852 o pay) (okPart460895 o pay))) (Book.pair 461012 (Book.pair 460974 (okPart460937 o pay) (okPart460974 o pay)) (Book.pair 461058 (okPart461012 o pay) (okPart461058 o pay)))))

end MelissenBridge.Graphs.C10
