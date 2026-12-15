import Six.Tab5.Symbols
import Six.Tab5.Exhaustive
import Six.Tab5.Cell279
import Six.Tab5.Cell295
import Six.Tab5.Cell311
import Six.Tab5.Cell318
import Six.Tab5.Cell334
import Six.Tab5.Cell350
import Six.Tab5.Cell366
import Six.Tab5.Cell382
import Six.Tab5.Cell398

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C5
open Malfatti Coding Coding.Tab5
open MelissenBridge.Cells MelissenBridge.Model
theorem section1_valid {T : Triangle} (o : Sorted T) : section1.done (Solved 5 T (goal T 5)) :=
  (Book.pair 295 (boxes279 o) (Book.pair 311 (boxes295 o) (boxes311 o)))

theorem section2_valid {T : Triangle} (o : Sorted T) : section2.done (Solved 5 T (goal T 5)) :=
  (Book.pair 366 (Book.pair 334 (boxes318 o) (Book.pair 350 (boxes334 o) (boxes350 o))) (Book.pair 382 (boxes366 o) (Book.pair 398 (boxes382 o) (boxes398 o))))

theorem solutions {T : Triangle} (o : Sorted T) : book.done (Solved 5 T (goal T 5)) :=
  assembled (symbols T) (section1_valid o) (section2_valid o)

theorem sorted_upper {T : Triangle} (o : Sorted T) (P : Packing T 5) (opt : P.RigidOptimal) :
    P.area ≤ goal T 5 := exhaustive (solutions o) P opt

end MelissenBridge.Graphs.C5
