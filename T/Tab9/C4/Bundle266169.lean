import T.Tab9.C4.Page266169
import T.Tab9.C4.Page266213
import T.Tab9.C4.Page266262
import T.Tab9.C4.Page266315
import T.Tab9.C4.Page266359
import T.Tab9.C4.Page266398
import T.Tab9.C4.Page266447
import T.Tab9.C4.Page266489
import T.Tab9.C4.Page266534
import T.Tab9.C4.Page266580
import T.Tab9.C4.Page266634
import T.Tab9.C4.Page266674
import T.Tab9.C4.Page266713
import T.Tab9.C4.Page266760
import T.Tab9.C4.Page266819
import T.Tab9.C4.Page266866

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub266169 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub266169.done (Solved 9 T B) :=
  (Book.pair 266534 (Book.pair 266359 (Book.pair 266262 (Book.pair 266213 (okPart266169 o pay) (okPart266213 o pay)) (Book.pair 266315 (okPart266262 o pay) (okPart266315 o pay))) (Book.pair 266447 (Book.pair 266398 (okPart266359 o pay) (okPart266398 o pay)) (Book.pair 266489 (okPart266447 o pay) (okPart266489 o pay)))) (Book.pair 266713 (Book.pair 266634 (Book.pair 266580 (okPart266534 o pay) (okPart266580 o pay)) (Book.pair 266674 (okPart266634 o pay) (okPart266674 o pay))) (Book.pair 266819 (Book.pair 266760 (okPart266713 o pay) (okPart266760 o pay)) (Book.pair 266866 (okPart266819 o pay) (okPart266866 o pay)))))

end MelissenBridge.Graphs.C9
