import T.Tab10.Book
import T.Tab10.C0.Full
import T.Tab10.C1.Full
import T.Tab10.C2.Full
import T.Tab10.C3.Full
import T.Tab10.C4.Full
import T.Tab10.C5.Full
import T.Tab10.C6.Full
import T.Tab10.C7.Full
import T.Tab10.C8.Full
import T.Tab10.C9.Full
import T.Tab10.C10.Full
import T.Tab10.C11.Full
import T.Tab10.C12.Full
import T.Tab10.C13.Full
import T.Tab10.C14.Full
import T.Tab10.C15.Full
import T.Tab10.C16.Full
import T.Tab10.C17.Full
import T.Tab10.C18.Full
import T.Tab10.C19.Full

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem solutions {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : book.done (Solved 10 T B) :=
  (Book.pair 655360 (Book.pair 327680 (Book.pair 131072 (Book.pair 65536 (verifiedChapter0 o pay) (verifiedChapter1 o pay)) (Book.pair 196608 (verifiedChapter2 o pay) (Book.pair 262144 (verifiedChapter3 o pay) (verifiedChapter4 o pay)))) (Book.pair 458752 (Book.pair 393216 (verifiedChapter5 o pay) (verifiedChapter6 o pay)) (Book.pair 524288 (verifiedChapter7 o pay) (Book.pair 589824 (verifiedChapter8 o pay) (verifiedChapter9 o pay))))) (Book.pair 983040 (Book.pair 786432 (Book.pair 720896 (verifiedChapter10 o pay) (verifiedChapter11 o pay)) (Book.pair 851968 (verifiedChapter12 o pay) (Book.pair 917504 (verifiedChapter13 o pay) (verifiedChapter14 o pay)))) (Book.pair 1114112 (Book.pair 1048576 (verifiedChapter15 o pay) (verifiedChapter16 o pay)) (Book.pair 1179648 (verifiedChapter17 o pay) (Book.pair 1245184 (verifiedChapter18 o pay) (verifiedChapter19 o pay))))))

end MelissenBridge.Graphs.C10
