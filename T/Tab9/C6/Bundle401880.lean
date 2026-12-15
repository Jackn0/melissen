import T.Tab9.C6.Page401880
import T.Tab9.C6.Page401905
import T.Tab9.C6.Page401947
import T.Tab9.C6.Page401980
import T.Tab9.C6.Page402026
import T.Tab9.C6.Page402059
import T.Tab9.C6.Page402094
import T.Tab9.C6.Page402141
import T.Tab9.C6.Page402189
import T.Tab9.C6.Page402232
import T.Tab9.C6.Page402277
import T.Tab9.C6.Page402319
import T.Tab9.C6.Page402357
import T.Tab9.C6.Page402398
import T.Tab9.C6.Page402436
import T.Tab9.C6.Page402471

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem okSub401880 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : sub401880.done (Solved 9 T B) :=
  (Book.pair 402189 (Book.pair 402026 (Book.pair 401947 (Book.pair 401905 (okPart401880 o pay) (okPart401905 o pay)) (Book.pair 401980 (okPart401947 o pay) (okPart401980 o pay))) (Book.pair 402094 (Book.pair 402059 (okPart402026 o pay) (okPart402059 o pay)) (Book.pair 402141 (okPart402094 o pay) (okPart402141 o pay)))) (Book.pair 402357 (Book.pair 402277 (Book.pair 402232 (okPart402189 o pay) (okPart402232 o pay)) (Book.pair 402319 (okPart402277 o pay) (okPart402319 o pay))) (Book.pair 402436 (Book.pair 402398 (okPart402357 o pay) (okPart402398 o pay)) (Book.pair 402471 (okPart402436 o pay) (okPart402471 o pay)))))

end MelissenBridge.Graphs.C9
