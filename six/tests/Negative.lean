import Six.Tab5.Book
import Six.Tab6.Book
import Six.ProofTree
/-! Positive and negative controls. Nothing in the proof imports this file. -/
set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace Controls
open MelissenBridge MelissenBridge.Cells

namespace Test5
def cell : Rect := bottom (left (top (left (bottom (left (domain))))))
def sample : Cert := (.leaf ⟨1,1,2,0⟩ [⟨⟨9596434,1131254450,1150425327⟩,⟨13202166,1127648716,1162457167⟩,⟨9609800,1131241084,1150407507⟩,⟨13207127,1127643755,1162449002⟩⟩,⟨⟨38403745,1102447136,1112031071⟩,⟨41732361,1099118520,1115512649⟩,⟨38453798,1102397083,1111961492⟩,⟨41744803,1099106078,1115488664⟩⟩,⟨⟨11288699,1129562184,991112501⟩,⟨11306785,1129544098,991139273⟩,⟨16435391,1124415491,975503787⟩,⟨16444906,1124405976,975522233⟩⟩,⟨⟨40021584,1100829298,1033622816⟩,⟨40081737,1100769144,1033715588⟩,⟨44264496,1096586385,1029447928⟩,⟨44286439,1096564443,1029495360⟩⟩,⟨⟨50021011,1021554440,1076320551⟩,⟨46027821,1023301683,1071313223⟩,⟨45220902,1024232007,1082101623⟩,⟨41653838,1025044594,1077145924⟩⟩])
def graph := Graphs.C5.g319
example : check 5 graph cell sample = true := by decide +kernel
example : check 5 graph domain .empty = false := by decide +kernel
example : check 5 graph cell .empty = false := by decide +kernel
example : check 4 graph cell sample = false := by decide +kernel
example : check 5 ((0,8) :: graph) cell sample = false := by decide +kernel
def change (f : Pixel → Pixel) : Cert → Cert
  | .leaf q (t :: ts) => .leaf q ({t with a := f t.a} :: ts)
  | p => p
example : check 5 graph cell (change (fun p => {p with r := p.r + 2^30}) sample) = false := by decide +kernel
example : check 5 graph cell (change (fun p => {p with x := p.x + 2^30}) sample) = false := by decide +kernel
example : Coding.Tree.has ⟨5,[],72694215974682751161037479303184384⟩ Coding.Tab5.tab0 = true := by decide +kernel
example : Coding.Tree.has ⟨5,[],72694215974682751161037479303184385⟩ Coding.Tab5.tab0 = false := by decide +kernel
end Test5

namespace Test6
def cell : Rect := left (top (left (bottom (left (domain)))))
def sample : Cert := (.leaf ⟨1,2,2,0⟩ [⟨⟨67109057,1073741824,1073741824⟩,⟨67109057,1073741824,1073741824⟩,⟨67109057,1073741824,1073741824⟩,⟨67109057,1073741824,1073741824⟩⟩,⟨⟨2445802,1138405092,1159959516⟩,⟨4258252,1136592635,1177176303⟩,⟨2445801,1138405092,1159959515⟩,⟨4258252,1136592635,1177176302⟩⟩,⟨⟨9782600,1131068284,1150177106⟩,⟨13457752,1127393131,1162036547⟩,⟨9782600,1131068284,1150177106⟩,⟨13457751,1127393132,1162036547⟩⟩,⟨⟨18940097,1121910784,1002438654⟩,⟨18940097,1121910785,1002438655⟩,⟨31719617,1109131264,981467135⟩,⟨31719617,1109131264,981467135⟩⟩,⟨⟨11398994,1129451889,1129057665⟩,⟨13855202,1126995680,1134726870⟩,⟨11398994,1129451889,1129057664⟩,⟨13855203,1126995679,1134726871⟩⟩,⟨⟨11421538,1111203892,1142760570⟩,⟨13869330,1103306453,1149129951⟩,⟨11421537,1111203893,1142760568⟩,⟨13869331,1103306451,1149129953⟩⟩])
def graph := Graphs.C6.g1540
example : check 6 graph cell sample = true := by decide +kernel
example : check 6 graph domain .empty = false := by decide +kernel
example : check 6 graph cell .empty = false := by decide +kernel
example : check 5 graph cell sample = false := by decide +kernel
example : check 6 ((0,9) :: graph) cell sample = false := by decide +kernel
def change (f : Pixel → Pixel) : Cert → Cert
  | .leaf q (t :: ts) => .leaf q ({t with a := f t.a} :: ts)
  | p => p
example : check 6 graph cell (change (fun p => {p with r := p.r + 2^30}) sample) = false := by decide +kernel
example : check 6 graph cell (change (fun p => {p with x := p.x + 2^30}) sample) = false := by decide +kernel
example : Coding.Tree.has ⟨6,[],4764088139384469051798326945821904338944⟩ Coding.Tab6.tab0 = true := by decide +kernel
example : Coding.Tree.has ⟨6,[],4764088139384469051798326945821904338945⟩ Coding.Tab6.tab0 = false := by decide +kernel
end Test6

end Controls
