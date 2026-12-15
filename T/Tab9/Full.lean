import T.Tab9.Book
import T.Tab9.C0.Full
import T.Tab9.C1.Full
import T.Tab9.C2.Full
import T.Tab9.C3.Full
import T.Tab9.C4.Full
import T.Tab9.C5.Full
import T.Tab9.C6.Full
import T.Tab9.C7.Full
import T.Tab9.C8.Full
import T.Tab9.C9.Full
import T.Tab9.C10.Full
import T.Tab9.C11.Full

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem solutions {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : book.done (Solved 9 T B) :=
  (Book.pair 393216 (Book.pair 196608 (Book.pair 65536 (verifiedChapter0 o pay) (Book.pair 131072 (verifiedChapter1 o pay) (verifiedChapter2 o pay))) (Book.pair 262144 (verifiedChapter3 o pay) (Book.pair 327680 (verifiedChapter4 o pay) (verifiedChapter5 o pay)))) (Book.pair 589824 (Book.pair 458752 (verifiedChapter6 o pay) (Book.pair 524288 (verifiedChapter7 o pay) (verifiedChapter8 o pay))) (Book.pair 655360 (verifiedChapter9 o pay) (Book.pair 720896 (verifiedChapter10 o pay) (verifiedChapter11 o pay)))))

end MelissenBridge.Graphs.C9
