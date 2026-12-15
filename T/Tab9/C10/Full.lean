import T.Tab9.C10.Book
import T.Tab9.C10.Bundle655360
import T.Tab9.C10.Bundle656088
import T.Tab9.C10.Bundle656672
import T.Tab9.C10.Bundle657336
import T.Tab9.C10.Bundle657952
import T.Tab9.C10.Bundle658595
import T.Tab9.C10.Bundle659294
import T.Tab9.C10.Bundle659970
import T.Tab9.C10.Bundle660635
import T.Tab9.C10.Bundle661193
import T.Tab9.C10.Bundle661895
import T.Tab9.C10.Bundle662507

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter10 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : chapter10.done (Solved 9 T B) :=
  (Book.pair 659294 (Book.pair 657336 (Book.pair 656088 (okSub655360 o pay) (Book.pair 656672 (okSub656088 o pay) (okSub656672 o pay))) (Book.pair 657952 (okSub657336 o pay) (Book.pair 658595 (okSub657952 o pay) (okSub658595 o pay)))) (Book.pair 661193 (Book.pair 659970 (okSub659294 o pay) (Book.pair 660635 (okSub659970 o pay) (okSub660635 o pay))) (Book.pair 661895 (okSub661193 o pay) (Book.pair 662507 (okSub661895 o pay) (okSub662507 o pay)))))

end MelissenBridge.Graphs.C9
