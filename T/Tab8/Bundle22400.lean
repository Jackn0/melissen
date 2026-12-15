import T.Tab8.Page22400
import T.Tab8.Page22440
import T.Tab8.Page22480
import T.Tab8.Page22520
import T.Tab8.Page22560
import T.Tab8.Page22600
import T.Tab8.Page22640
import T.Tab8.Page22680
import T.Tab8.Page22720
import T.Tab8.Page22760
import T.Tab8.Page22800
import T.Tab8.Page22840
import T.Tab8.Page22880
import T.Tab8.Page22920
import T.Tab8.Page22960
import T.Tab8.Page23000
import T.Tab8.Page23040
import T.Tab8.Page23080
import T.Tab8.Page23120
import T.Tab8.Page23160

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C8
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub22400 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 8 B) : sub22400.done (Solved 8 T B) :=
  (Book.pair 22800 (Book.pair 22600 (Book.pair 22480 (Book.pair 22440 (okPart22400 o pay) (okPart22440 o pay)) (Book.pair 22520 (okPart22480 o pay) (Book.pair 22560 (okPart22520 o pay) (okPart22560 o pay)))) (Book.pair 22680 (Book.pair 22640 (okPart22600 o pay) (okPart22640 o pay)) (Book.pair 22720 (okPart22680 o pay) (Book.pair 22760 (okPart22720 o pay) (okPart22760 o pay))))) (Book.pair 23000 (Book.pair 22880 (Book.pair 22840 (okPart22800 o pay) (okPart22840 o pay)) (Book.pair 22920 (okPart22880 o pay) (Book.pair 22960 (okPart22920 o pay) (okPart22960 o pay)))) (Book.pair 23080 (Book.pair 23040 (okPart23000 o pay) (okPart23040 o pay)) (Book.pair 23120 (okPart23080 o pay) (Book.pair 23160 (okPart23120 o pay) (okPart23160 o pay))))))

end MelissenBridge.Graphs.C8
