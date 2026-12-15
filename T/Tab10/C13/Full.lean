import T.Tab10.C13.Book
import T.Tab10.C13.Bundle851968
import T.Tab10.C13.Bundle852764
import T.Tab10.C13.Bundle853390
import T.Tab10.C13.Bundle854100
import T.Tab10.C13.Bundle854790
import T.Tab10.C13.Bundle855578
import T.Tab10.C13.Bundle856396
import T.Tab10.C13.Bundle857233
import T.Tab10.C13.Bundle857906
import T.Tab10.C13.Bundle858674
import T.Tab10.C13.Bundle859571
import T.Tab10.C13.Bundle860494

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter13 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : chapter13.done (Solved 10 T B) :=
  (Book.pair 856396 (Book.pair 854100 (Book.pair 852764 (okSub851968 o pay) (Book.pair 853390 (okSub852764 o pay) (okSub853390 o pay))) (Book.pair 854790 (okSub854100 o pay) (Book.pair 855578 (okSub854790 o pay) (okSub855578 o pay)))) (Book.pair 858674 (Book.pair 857233 (okSub856396 o pay) (Book.pair 857906 (okSub857233 o pay) (okSub857906 o pay))) (Book.pair 859571 (okSub858674 o pay) (Book.pair 860494 (okSub859571 o pay) (okSub860494 o pay)))))

end MelissenBridge.Graphs.C10
