import T.Tab9.C4.Book
import T.Tab9.C4.Bundle262144
import T.Tab9.C4.Bundle262757
import T.Tab9.C4.Bundle263432
import T.Tab9.C4.Bundle264151
import T.Tab9.C4.Bundle264781
import T.Tab9.C4.Bundle265383
import T.Tab9.C4.Bundle266169
import T.Tab9.C4.Bundle266907
import T.Tab9.C4.Bundle267499
import T.Tab9.C4.Bundle268122
import T.Tab9.C4.Bundle268801
import T.Tab9.C4.Bundle269608
import T.Tab9.C4.Bundle270323

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C9
open Malfatti Coding
open MelissenBridge.Cells MelissenBridge.Model MelissenBridge.Further
theorem verifiedChapter4 {T : Triangle} {B : ℝ} (o : Sorted T) (pay : Paid T 9 B) : chapter4.done (Solved 9 T B) :=
  (Book.pair 266169 (Book.pair 264151 (Book.pair 262757 (okSub262144 o pay) (Book.pair 263432 (okSub262757 o pay) (okSub263432 o pay))) (Book.pair 264781 (okSub264151 o pay) (Book.pair 265383 (okSub264781 o pay) (okSub265383 o pay)))) (Book.pair 268122 (Book.pair 266907 (okSub266169 o pay) (Book.pair 267499 (okSub266907 o pay) (okSub267499 o pay))) (Book.pair 269608 (Book.pair 268801 (okSub268122 o pay) (okSub268801 o pay)) (Book.pair 270323 (okSub269608 o pay) (okSub270323 o pay)))))

end MelissenBridge.Graphs.C9
