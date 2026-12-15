import T.Tab9.C2.Book
import T.Tab9.C2.Bundle131072
import T.Tab9.C2.Bundle131786
import T.Tab9.C2.Bundle132665
import T.Tab9.C2.Bundle133398
import T.Tab9.C2.Bundle134175
import T.Tab9.C2.Bundle135059
import T.Tab9.C2.Bundle135949
import T.Tab9.C2.Bundle136673
import T.Tab9.C2.Bundle137443
import T.Tab9.C2.Bundle138077
import T.Tab9.C2.Bundle138923
import T.Tab9.C2.Bundle139537
import T.Tab9.C2.Bundle140320
import T.Tab9.C2.Bundle141004
import T.Tab9.C2.Bundle141702
import T.Tab9.C2.Bundle142537
import T.Tab9.C2.Bundle143205
import T.Tab9.C2.Bundle143830
import T.Tab9.C2.Bundle144610
import T.Tab9.C2.Bundle145353
import T.Tab9.C2.Bundle146086
import T.Tab9.C2.Bundle146711

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter2 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : chapter2.done (Solved 9 T B) :=
  (Book.pair 139537 (Book.pair 135059 (Book.pair 132665 (Book.pair 131786 (okSub131072 o pay) (okSub131786 o pay)) (Book.pair 133398 (okSub132665 o pay) (Book.pair 134175 (okSub133398 o pay) (okSub134175 o pay)))) (Book.pair 137443 (Book.pair 135949 (okSub135059 o pay) (Book.pair 136673 (okSub135949 o pay) (okSub136673 o pay))) (Book.pair 138077 (okSub137443 o pay) (Book.pair 138923 (okSub138077 o pay) (okSub138923 o pay))))) (Book.pair 143205 (Book.pair 141004 (Book.pair 140320 (okSub139537 o pay) (okSub140320 o pay)) (Book.pair 141702 (okSub141004 o pay) (Book.pair 142537 (okSub141702 o pay) (okSub142537 o pay)))) (Book.pair 145353 (Book.pair 143830 (okSub143205 o pay) (Book.pair 144610 (okSub143830 o pay) (okSub144610 o pay))) (Book.pair 146086 (okSub145353 o pay) (Book.pair 146711 (okSub146086 o pay) (okSub146711 o pay))))))

end MelissenBridge.Graphs.C9
