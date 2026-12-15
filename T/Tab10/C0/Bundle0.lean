import T.Tab10.C0.Page0
import T.Tab10.C0.Page77
import T.Tab10.C0.Page136
import T.Tab10.C0.Page212
import T.Tab10.C0.Page273
import T.Tab10.C0.Page335
import T.Tab10.C0.Page395
import T.Tab10.C0.Page445
import T.Tab10.C0.Page509
import T.Tab10.C0.Page570
import T.Tab10.C0.Page646
import T.Tab10.C0.Page727
import T.Tab10.C0.Page803
import T.Tab10.C0.Page871
import T.Tab10.C0.Page949
import T.Tab10.C0.Page1023

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub0 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : sub0.done (Solved 10 T B) :=
  (Book.pair 509 (Book.pair 273 (Book.pair 136 (Book.pair 77 (okPart0 o pay) (okPart77 o pay)) (Book.pair 212 (okPart136 o pay) (okPart212 o pay))) (Book.pair 395 (Book.pair 335 (okPart273 o pay) (okPart335 o pay)) (Book.pair 445 (okPart395 o pay) (okPart445 o pay)))) (Book.pair 803 (Book.pair 646 (Book.pair 570 (okPart509 o pay) (okPart570 o pay)) (Book.pair 727 (okPart646 o pay) (okPart727 o pay))) (Book.pair 949 (Book.pair 871 (okPart803 o pay) (okPart871 o pay)) (Book.pair 1023 (okPart949 o pay) (okPart1023 o pay)))))

end MelissenBridge.Graphs.C10
