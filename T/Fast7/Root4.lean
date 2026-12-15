import T.Fast7.Check4_2
import T.Fast7.Check4_4
import T.Fast7.Check4_6
import T.Fast7.Check4_7
import T.Fast7.Check4_8
import T.Fast7.Check4_9

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C7.Fast
open Malfatti MelissenBridge.Polygon
def tab4 : Lookup := (.pivot 0 (.pivot 477694400904094103089524553331769344 (.pivot 207695281182604530020769101739196416 b4_0 b4_1) (.pivot 21778102641078782360885027155293725786112 b4_2 (.pivot 43556444121870924583218612451520246972416 b4_3 b4_4))) (.pivot 1516495590803672808571704935024171444829421568 (.pivot 49000795839106466884148493194546003312640 b4_5 b4_6) (.pivot 0 b4_7 (.pivot 0 b4_8 b4_9))))
private theorem ok4 : allBelow 7 (fun x => find x tab4) 5 (Polygon.begin 4) = true := by decide +kernel
theorem enter4 {T : Triangle} {B : ℝ} (sol : book.done (Solved 7 T B)) : Safe 7 (Target 7 T B) (Polygon.begin 4) := by
  have h : invariant (Safe 7 (Target 7 T B)) tab4 := (meet 0 (meet 477694400904094103089524553331769344 (meet 207695281182604530020769101739196416 (pb4_0 sol) (pb4_1 sol)) (meet 21778102641078782360885027155293725786112 (pb4_2 sol) (meet 43556444121870924583218612451520246972416 (pb4_3 sol) (pb4_4 sol)))) (meet 1516495590803672808571704935024171444829421568 (meet 49000795839106466884148493194546003312640 (pb4_5 sol) (pb4_6 sol)) (meet 0 (pb4_7 sol) (meet 0 (pb4_8 sol) (pb4_9 sol)))))
  exact outer h ok4
end MelissenBridge.Graphs.C7.Fast
