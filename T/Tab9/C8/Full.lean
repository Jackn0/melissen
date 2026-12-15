import T.Tab9.C8.Book
import T.Tab9.C8.Bundle524288
import T.Tab9.C8.Bundle525034
import T.Tab9.C8.Bundle525647
import T.Tab9.C8.Bundle526257
import T.Tab9.C8.Bundle526906
import T.Tab9.C8.Bundle527662
import T.Tab9.C8.Bundle528400
import T.Tab9.C8.Bundle529039
import T.Tab9.C8.Bundle529658
import T.Tab9.C8.Bundle530342
import T.Tab9.C8.Bundle530965
import T.Tab9.C8.Bundle531654

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter8 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : chapter8.done (Solved 9 T B) :=
  (Book.pair 528400 (Book.pair 526257 (Book.pair 525034 (okSub524288 o pay) (Book.pair 525647 (okSub525034 o pay) (okSub525647 o pay))) (Book.pair 526906 (okSub526257 o pay) (Book.pair 527662 (okSub526906 o pay) (okSub527662 o pay)))) (Book.pair 530342 (Book.pair 529039 (okSub528400 o pay) (Book.pair 529658 (okSub529039 o pay) (okSub529658 o pay))) (Book.pair 530965 (okSub530342 o pay) (Book.pair 531654 (okSub530965 o pay) (okSub531654 o pay)))))

end MelissenBridge.Graphs.C9
