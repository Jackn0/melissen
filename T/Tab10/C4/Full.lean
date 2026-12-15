import T.Tab10.C4.Book
import T.Tab10.C4.Bundle262144
import T.Tab10.C4.Bundle263073
import T.Tab10.C4.Bundle263894
import T.Tab10.C4.Bundle264868
import T.Tab10.C4.Bundle265819
import T.Tab10.C4.Bundle266617
import T.Tab10.C4.Bundle267527
import T.Tab10.C4.Bundle268367
import T.Tab10.C4.Bundle269322
import T.Tab10.C4.Bundle269989
import T.Tab10.C4.Bundle270938

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C10
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter4 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Series.Pays T 10 B) : chapter4.done (Solved 10 T B) :=
  (Book.pair 266617 (Book.pair 263894 (Book.pair 263073 (okSub262144 o pay) (okSub263073 o pay)) (Book.pair 264868 (okSub263894 o pay) (Book.pair 265819 (okSub264868 o pay) (okSub265819 o pay)))) (Book.pair 269322 (Book.pair 267527 (okSub266617 o pay) (Book.pair 268367 (okSub267527 o pay) (okSub268367 o pay))) (Book.pair 269989 (okSub269322 o pay) (Book.pair 270938 (okSub269989 o pay) (okSub270938 o pay)))))

end MelissenBridge.Graphs.C10
