import Six.Tab5.Book
import Six.Symbolic

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C5
open Malfatti Coding Coding.Tab5

open MelissenBridge.Model
private theorem one0 (T : Triangle) {g : Graph} {p : Plan} (h : planOK 5 g p = true) :
    (Book.single g).done (Solved 5 T (goal T 5)) := planned T (by decide) h
def planS0 : Plan := ⟨0,0,4,[.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1]⟩
private theorem ok0 : planOK 5 g0 planS0 = true := by decide +kernel
def planS1 : Plan := ⟨0,1,3,[.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0]⟩
private theorem ok1 : planOK 5 g1 planS1 = true := by decide +kernel
def planS2 : Plan := ⟨0,0,3,[.root,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 2 false]⟩
private theorem ok2 : planOK 5 g2 planS2 = true := by decide +kernel
def planS3 : Plan := ⟨0,0,3,[.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 1 false]⟩
private theorem ok3 : planOK 5 g3 planS3 = true := by decide +kernel
def planS4 : Plan := ⟨0,0,3,[.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 false]⟩
private theorem ok4 : planOK 5 g4 planS4 = true := by decide +kernel
def planS5 : Plan := ⟨0,2,2,[.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0]⟩
private theorem ok5 : planOK 5 g5 planS5 = true := by decide +kernel
def planS6 : Plan := ⟨0,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false]⟩
private theorem ok6 : planOK 5 g6 planS6 = true := by decide +kernel
def planS7 : Plan := ⟨0,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true]⟩
private theorem ok7 : planOK 5 g7 planS7 = true := by decide +kernel
def planS8 : Plan := ⟨0,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 false]⟩
private theorem ok8 : planOK 5 g8 planS8 = true := by decide +kernel
def planS9 : Plan := ⟨0,0,2,[.root,.stem 2 0,.stem 2 1,.aux 2 1 false,.aux 2 1 false]⟩
private theorem ok9 : planOK 5 g9 planS9 = true := by decide +kernel
def planS10 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok10 : planOK 5 g10 planS10 = true := by decide +kernel
def planS11 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 1 false]⟩
private theorem ok11 : planOK 5 g11 planS11 = true := by decide +kernel
def planS12 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok12 : planOK 5 g12 planS12 = true := by decide +kernel
def planS13 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.aux 2 1 false]⟩
private theorem ok13 : planOK 5 g13 planS13 = true := by decide +kernel
def planS14 : Plan := ⟨0,3,1,[.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1]⟩
private theorem ok14 : planOK 5 g14 planS14 = true := by decide +kernel
def planS15 : Plan := ⟨0,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false]⟩
private theorem ok15 : planOK 5 g15 planS15 = true := by decide +kernel
theorem sym0 (T : Triangle) : part0.done (Solved 5 T (goal T 5)) :=
  (Book.pair 8 (Book.pair 4 (Book.pair 2 (Book.pair 1 (one0 T ok0) (one0 T ok1)) (Book.pair 3 (one0 T ok2) (one0 T ok3))) (Book.pair 6 (Book.pair 5 (one0 T ok4) (one0 T ok5)) (Book.pair 7 (one0 T ok6) (one0 T ok7)))) (Book.pair 12 (Book.pair 10 (Book.pair 9 (one0 T ok8) (one0 T ok9)) (Book.pair 11 (one0 T ok10) (one0 T ok11))) (Book.pair 14 (Book.pair 13 (one0 T ok12) (one0 T ok13)) (Book.pair 15 (one0 T ok14) (one0 T ok15)))))
def planS16 : Plan := ⟨0,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true]⟩
private theorem ok16 : planOK 5 g16 planS16 = true := by decide +kernel
def planS17 : Plan := ⟨0,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true]⟩
private theorem ok17 : planOK 5 g17 planS17 = true := by decide +kernel
def planS18 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 true]⟩
private theorem ok18 : planOK 5 g18 planS18 = true := by decide +kernel
def planS19 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok19 : planOK 5 g19 planS19 = true := by decide +kernel
def planS20 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok20 : planOK 5 g20 planS20 = true := by decide +kernel
def planS21 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok21 : planOK 5 g21 planS21 = true := by decide +kernel
def planS22 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok22 : planOK 5 g22 planS22 = true := by decide +kernel
def planS23 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok23 : planOK 5 g23 planS23 = true := by decide +kernel
def planS24 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok24 : planOK 5 g24 planS24 = true := by decide +kernel
def planS25 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok25 : planOK 5 g25 planS25 = true := by decide +kernel
def planS26 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok26 : planOK 5 g26 planS26 = true := by decide +kernel
def planS27 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok27 : planOK 5 g27 planS27 = true := by decide +kernel
def planS28 : Plan := ⟨0,4,0,[.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1]⟩
private theorem ok28 : planOK 5 g28 planS28 = true := by decide +kernel
def planS29 : Plan := ⟨0,3,0,[.root,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true]⟩
private theorem ok29 : planOK 5 g29 planS29 = true := by decide +kernel
def planS30 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true]⟩
private theorem ok30 : planOK 5 g30 planS30 = true := by decide +kernel
def planS31 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true]⟩
private theorem ok31 : planOK 5 g31 planS31 = true := by decide +kernel
theorem sym16 (T : Triangle) : part16.done (Solved 5 T (goal T 5)) :=
  (Book.pair 24 (Book.pair 20 (Book.pair 18 (Book.pair 17 (one0 T ok16) (one0 T ok17)) (Book.pair 19 (one0 T ok18) (one0 T ok19))) (Book.pair 22 (Book.pair 21 (one0 T ok20) (one0 T ok21)) (Book.pair 23 (one0 T ok22) (one0 T ok23)))) (Book.pair 28 (Book.pair 26 (Book.pair 25 (one0 T ok24) (one0 T ok25)) (Book.pair 27 (one0 T ok26) (one0 T ok27))) (Book.pair 30 (Book.pair 29 (one0 T ok28) (one0 T ok29)) (Book.pair 31 (one0 T ok30) (one0 T ok31)))))
def planS32 : Plan := ⟨0,2,0,[.root,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 true]⟩
private theorem ok32 : planOK 5 g32 planS32 = true := by decide +kernel
def planS33 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok33 : planOK 5 g33 planS33 = true := by decide +kernel
def planS34 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 true]⟩
private theorem ok34 : planOK 5 g34 planS34 = true := by decide +kernel
def planS35 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok35 : planOK 5 g35 planS35 = true := by decide +kernel
def planS36 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true]⟩
private theorem ok36 : planOK 5 g36 planS36 = true := by decide +kernel
def planS37 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok37 : planOK 5 g37 planS37 = true := by decide +kernel
def planS38 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok38 : planOK 5 g38 planS38 = true := by decide +kernel
def planS39 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok39 : planOK 5 g39 planS39 = true := by decide +kernel
def planS40 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok40 : planOK 5 g40 planS40 = true := by decide +kernel
def planS41 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok41 : planOK 5 g41 planS41 = true := by decide +kernel
def planS42 : Plan := ⟨1,0,3,[.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0]⟩
private theorem ok42 : planOK 5 g42 planS42 = true := by decide +kernel
def planS43 : Plan := ⟨0,0,3,[.root,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 2 true]⟩
private theorem ok43 : planOK 5 g43 planS43 = true := by decide +kernel
def planS44 : Plan := ⟨0,0,3,[.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 1 true]⟩
private theorem ok44 : planOK 5 g44 planS44 = true := by decide +kernel
def planS45 : Plan := ⟨0,0,3,[.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true]⟩
private theorem ok45 : planOK 5 g45 planS45 = true := by decide +kernel
def planS46 : Plan := ⟨1,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0]⟩
private theorem ok46 : planOK 5 g46 planS46 = true := by decide +kernel
def planS47 : Plan := ⟨0,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true]⟩
private theorem ok47 : planOK 5 g47 planS47 = true := by decide +kernel
theorem sym32 (T : Triangle) : part32.done (Solved 5 T (goal T 5)) :=
  (Book.pair 40 (Book.pair 36 (Book.pair 34 (Book.pair 33 (one0 T ok32) (one0 T ok33)) (Book.pair 35 (one0 T ok34) (one0 T ok35))) (Book.pair 38 (Book.pair 37 (one0 T ok36) (one0 T ok37)) (Book.pair 39 (one0 T ok38) (one0 T ok39)))) (Book.pair 44 (Book.pair 42 (Book.pair 41 (one0 T ok40) (one0 T ok41)) (Book.pair 43 (one0 T ok42) (one0 T ok43))) (Book.pair 46 (Book.pair 45 (one0 T ok44) (one0 T ok45)) (Book.pair 47 (one0 T ok46) (one0 T ok47)))))
def planS48 : Plan := ⟨0,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 true]⟩
private theorem ok48 : planOK 5 g48 planS48 = true := by decide +kernel
def planS49 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0]⟩
private theorem ok49 : planOK 5 g49 planS49 = true := by decide +kernel
def planS50 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 0]⟩
private theorem ok50 : planOK 5 g50 planS50 = true := by decide +kernel
def planS51 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 true]⟩
private theorem ok51 : planOK 5 g51 planS51 = true := by decide +kernel
def planS52 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 1 true]⟩
private theorem ok52 : planOK 5 g52 planS52 = true := by decide +kernel
def planS53 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.aux 2 0 true]⟩
private theorem ok53 : planOK 5 g53 planS53 = true := by decide +kernel
def planS54 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.aux 2 1 true]⟩
private theorem ok54 : planOK 5 g54 planS54 = true := by decide +kernel
def planS55 : Plan := ⟨0,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 false]⟩
private theorem ok55 : planOK 5 g55 planS55 = true := by decide +kernel
def planS56 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok56 : planOK 5 g56 planS56 = true := by decide +kernel
def planS57 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.aux 2 1 false]⟩
private theorem ok57 : planOK 5 g57 planS57 = true := by decide +kernel
def planS58 : Plan := ⟨1,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0]⟩
private theorem ok58 : planOK 5 g58 planS58 = true := by decide +kernel
def planS59 : Plan := ⟨0,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true]⟩
private theorem ok59 : planOK 5 g59 planS59 = true := by decide +kernel
def planS60 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0]⟩
private theorem ok60 : planOK 5 g60 planS60 = true := by decide +kernel
def planS61 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0]⟩
private theorem ok61 : planOK 5 g61 planS61 = true := by decide +kernel
def planS62 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 true]⟩
private theorem ok62 : planOK 5 g62 planS62 = true := by decide +kernel
def planS63 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true]⟩
private theorem ok63 : planOK 5 g63 planS63 = true := by decide +kernel
theorem sym48 (T : Triangle) : part48.done (Solved 5 T (goal T 5)) :=
  (Book.pair 56 (Book.pair 52 (Book.pair 50 (Book.pair 49 (one0 T ok48) (one0 T ok49)) (Book.pair 51 (one0 T ok50) (one0 T ok51))) (Book.pair 54 (Book.pair 53 (one0 T ok52) (one0 T ok53)) (Book.pair 55 (one0 T ok54) (one0 T ok55)))) (Book.pair 60 (Book.pair 58 (Book.pair 57 (one0 T ok56) (one0 T ok57)) (Book.pair 59 (one0 T ok58) (one0 T ok59))) (Book.pair 62 (Book.pair 61 (one0 T ok60) (one0 T ok61)) (Book.pair 63 (one0 T ok62) (one0 T ok63)))))
def planS64 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0]⟩
private theorem ok64 : planOK 5 g64 planS64 = true := by decide +kernel
def planS65 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0]⟩
private theorem ok65 : planOK 5 g65 planS65 = true := by decide +kernel
def planS66 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 true]⟩
private theorem ok66 : planOK 5 g66 planS66 = true := by decide +kernel
def planS67 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 true]⟩
private theorem ok67 : planOK 5 g67 planS67 = true := by decide +kernel
def planS68 : Plan := ⟨0,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 false]⟩
private theorem ok68 : planOK 5 g68 planS68 = true := by decide +kernel
def planS69 : Plan := ⟨0,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 false]⟩
private theorem ok69 : planOK 5 g69 planS69 = true := by decide +kernel
def planS70 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 false]⟩
private theorem ok70 : planOK 5 g70 planS70 = true := by decide +kernel
def planS71 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 false]⟩
private theorem ok71 : planOK 5 g71 planS71 = true := by decide +kernel
def planS72 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok72 : planOK 5 g72 planS72 = true := by decide +kernel
def planS73 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok73 : planOK 5 g73 planS73 = true := by decide +kernel
def planS74 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok74 : planOK 5 g74 planS74 = true := by decide +kernel
def planS75 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok75 : planOK 5 g75 planS75 = true := by decide +kernel
def planS76 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok76 : planOK 5 g76 planS76 = true := by decide +kernel
def planS77 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok77 : planOK 5 g77 planS77 = true := by decide +kernel
def planS78 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok78 : planOK 5 g78 planS78 = true := by decide +kernel
def planS79 : Plan := ⟨1,3,0,[.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0]⟩
private theorem ok79 : planOK 5 g79 planS79 = true := by decide +kernel
theorem sym64 (T : Triangle) : part64.done (Solved 5 T (goal T 5)) :=
  (Book.pair 72 (Book.pair 68 (Book.pair 66 (Book.pair 65 (one0 T ok64) (one0 T ok65)) (Book.pair 67 (one0 T ok66) (one0 T ok67))) (Book.pair 70 (Book.pair 69 (one0 T ok68) (one0 T ok69)) (Book.pair 71 (one0 T ok70) (one0 T ok71)))) (Book.pair 76 (Book.pair 74 (Book.pair 73 (one0 T ok72) (one0 T ok73)) (Book.pair 75 (one0 T ok74) (one0 T ok75))) (Book.pair 78 (Book.pair 77 (one0 T ok76) (one0 T ok77)) (Book.pair 79 (one0 T ok78) (one0 T ok79)))))
def planS80 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0]⟩
private theorem ok80 : planOK 5 g80 planS80 = true := by decide +kernel
def planS81 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0]⟩
private theorem ok81 : planOK 5 g81 planS81 = true := by decide +kernel
def planS82 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0]⟩
private theorem ok82 : planOK 5 g82 planS82 = true := by decide +kernel
def planS83 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0]⟩
private theorem ok83 : planOK 5 g83 planS83 = true := by decide +kernel
def planS84 : Plan := ⟨0,3,0,[.root,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 false]⟩
private theorem ok84 : planOK 5 g84 planS84 = true := by decide +kernel
def planS85 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 false]⟩
private theorem ok85 : planOK 5 g85 planS85 = true := by decide +kernel
def planS86 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 false]⟩
private theorem ok86 : planOK 5 g86 planS86 = true := by decide +kernel
def planS87 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]⟩
private theorem ok87 : planOK 5 g87 planS87 = true := by decide +kernel
def planS88 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 false]⟩
private theorem ok88 : planOK 5 g88 planS88 = true := by decide +kernel
def planS89 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 0 false]⟩
private theorem ok89 : planOK 5 g89 planS89 = true := by decide +kernel
def planS90 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 false]⟩
private theorem ok90 : planOK 5 g90 planS90 = true := by decide +kernel
def planS91 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok91 : planOK 5 g91 planS91 = true := by decide +kernel
def planS92 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true]⟩
private theorem ok92 : planOK 5 g92 planS92 = true := by decide +kernel
def planS93 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 false]⟩
private theorem ok93 : planOK 5 g93 planS93 = true := by decide +kernel
def planS94 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 false]⟩
private theorem ok94 : planOK 5 g94 planS94 = true := by decide +kernel
def planS95 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok95 : planOK 5 g95 planS95 = true := by decide +kernel
theorem sym80 (T : Triangle) : part80.done (Solved 5 T (goal T 5)) :=
  (Book.pair 88 (Book.pair 84 (Book.pair 82 (Book.pair 81 (one0 T ok80) (one0 T ok81)) (Book.pair 83 (one0 T ok82) (one0 T ok83))) (Book.pair 86 (Book.pair 85 (one0 T ok84) (one0 T ok85)) (Book.pair 87 (one0 T ok86) (one0 T ok87)))) (Book.pair 92 (Book.pair 90 (Book.pair 89 (one0 T ok88) (one0 T ok89)) (Book.pair 91 (one0 T ok90) (one0 T ok91))) (Book.pair 94 (Book.pair 93 (one0 T ok92) (one0 T ok93)) (Book.pair 95 (one0 T ok94) (one0 T ok95)))))
def planS96 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok96 : planOK 5 g96 planS96 = true := by decide +kernel
def planS97 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok97 : planOK 5 g97 planS97 = true := by decide +kernel
def planS98 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok98 : planOK 5 g98 planS98 = true := by decide +kernel
def planS99 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok99 : planOK 5 g99 planS99 = true := by decide +kernel
def planS100 : Plan := ⟨2,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0]⟩
private theorem ok100 : planOK 5 g100 planS100 = true := by decide +kernel
def planS101 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true]⟩
private theorem ok101 : planOK 5 g101 planS101 = true := by decide +kernel
def planS102 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 false]⟩
private theorem ok102 : planOK 5 g102 planS102 = true := by decide +kernel
def planS103 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 1 true]⟩
private theorem ok103 : planOK 5 g103 planS103 = true := by decide +kernel
def planS104 : Plan := ⟨0,0,2,[.root,.stem 2 0,.stem 2 1,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok104 : planOK 5 g104 planS104 = true := by decide +kernel
def planS105 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok105 : planOK 5 g105 planS105 = true := by decide +kernel
def planS106 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 1 true]⟩
private theorem ok106 : planOK 5 g106 planS106 = true := by decide +kernel
def planS107 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok107 : planOK 5 g107 planS107 = true := by decide +kernel
def planS108 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok108 : planOK 5 g108 planS108 = true := by decide +kernel
def planS109 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 true]⟩
private theorem ok109 : planOK 5 g109 planS109 = true := by decide +kernel
def planS110 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok110 : planOK 5 g110 planS110 = true := by decide +kernel
def planS111 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok111 : planOK 5 g111 planS111 = true := by decide +kernel
theorem sym96 (T : Triangle) : part96.done (Solved 5 T (goal T 5)) :=
  (Book.pair 104 (Book.pair 100 (Book.pair 98 (Book.pair 97 (one0 T ok96) (one0 T ok97)) (Book.pair 99 (one0 T ok98) (one0 T ok99))) (Book.pair 102 (Book.pair 101 (one0 T ok100) (one0 T ok101)) (Book.pair 103 (one0 T ok102) (one0 T ok103)))) (Book.pair 108 (Book.pair 106 (Book.pair 105 (one0 T ok104) (one0 T ok105)) (Book.pair 107 (one0 T ok106) (one0 T ok107))) (Book.pair 110 (Book.pair 109 (one0 T ok108) (one0 T ok109)) (Book.pair 111 (one0 T ok110) (one0 T ok111)))))
def planS112 : Plan := ⟨2,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0]⟩
private theorem ok112 : planOK 5 g112 planS112 = true := by decide +kernel
def planS113 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true]⟩
private theorem ok113 : planOK 5 g113 planS113 = true := by decide +kernel
def planS114 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false]⟩
private theorem ok114 : planOK 5 g114 planS114 = true := by decide +kernel
def planS115 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok115 : planOK 5 g115 planS115 = true := by decide +kernel
def planS116 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok116 : planOK 5 g116 planS116 = true := by decide +kernel
def planS117 : Plan := ⟨2,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0]⟩
private theorem ok117 : planOK 5 g117 planS117 = true := by decide +kernel
def planS118 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 2 0 true]⟩
private theorem ok118 : planOK 5 g118 planS118 = true := by decide +kernel
def planS119 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false]⟩
private theorem ok119 : planOK 5 g119 planS119 = true := by decide +kernel
def planS120 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok120 : planOK 5 g120 planS120 = true := by decide +kernel
def planS121 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok121 : planOK 5 g121 planS121 = true := by decide +kernel
def planS122 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 1 0 false]⟩
private theorem ok122 : planOK 5 g122 planS122 = true := by decide +kernel
def planS123 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true]⟩
private theorem ok123 : planOK 5 g123 planS123 = true := by decide +kernel
def planS124 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 false]⟩
private theorem ok124 : planOK 5 g124 planS124 = true := by decide +kernel
def planS125 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok125 : planOK 5 g125 planS125 = true := by decide +kernel
def planS126 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 true]⟩
private theorem ok126 : planOK 5 g126 planS126 = true := by decide +kernel
def planS127 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 2 0 false]⟩
private theorem ok127 : planOK 5 g127 planS127 = true := by decide +kernel
theorem sym112 (T : Triangle) : part112.done (Solved 5 T (goal T 5)) :=
  (Book.pair 120 (Book.pair 116 (Book.pair 114 (Book.pair 113 (one0 T ok112) (one0 T ok113)) (Book.pair 115 (one0 T ok114) (one0 T ok115))) (Book.pair 118 (Book.pair 117 (one0 T ok116) (one0 T ok117)) (Book.pair 119 (one0 T ok118) (one0 T ok119)))) (Book.pair 124 (Book.pair 122 (Book.pair 121 (one0 T ok120) (one0 T ok121)) (Book.pair 123 (one0 T ok122) (one0 T ok123))) (Book.pair 126 (Book.pair 125 (one0 T ok124) (one0 T ok125)) (Book.pair 127 (one0 T ok126) (one0 T ok127)))))
def planS128 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 false]⟩
private theorem ok128 : planOK 5 g128 planS128 = true := by decide +kernel
def planS129 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok129 : planOK 5 g129 planS129 = true := by decide +kernel
def planS130 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok130 : planOK 5 g130 planS130 = true := by decide +kernel
def planS131 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok131 : planOK 5 g131 planS131 = true := by decide +kernel
def planS132 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok132 : planOK 5 g132 planS132 = true := by decide +kernel
def planS133 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok133 : planOK 5 g133 planS133 = true := by decide +kernel
def planS134 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok134 : planOK 5 g134 planS134 = true := by decide +kernel
def planS135 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok135 : planOK 5 g135 planS135 = true := by decide +kernel
def planS136 : Plan := ⟨2,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0]⟩
private theorem ok136 : planOK 5 g136 planS136 = true := by decide +kernel
def planS137 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false]⟩
private theorem ok137 : planOK 5 g137 planS137 = true := by decide +kernel
def planS138 : Plan := ⟨2,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0]⟩
private theorem ok138 : planOK 5 g138 planS138 = true := by decide +kernel
def planS139 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false]⟩
private theorem ok139 : planOK 5 g139 planS139 = true := by decide +kernel
def planS140 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false]⟩
private theorem ok140 : planOK 5 g140 planS140 = true := by decide +kernel
def planS141 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true]⟩
private theorem ok141 : planOK 5 g141 planS141 = true := by decide +kernel
def planS142 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 1 false]⟩
private theorem ok142 : planOK 5 g142 planS142 = true := by decide +kernel
def planS143 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false]⟩
private theorem ok143 : planOK 5 g143 planS143 = true := by decide +kernel
theorem sym128 (T : Triangle) : part128.done (Solved 5 T (goal T 5)) :=
  (Book.pair 136 (Book.pair 132 (Book.pair 130 (Book.pair 129 (one0 T ok128) (one0 T ok129)) (Book.pair 131 (one0 T ok130) (one0 T ok131))) (Book.pair 134 (Book.pair 133 (one0 T ok132) (one0 T ok133)) (Book.pair 135 (one0 T ok134) (one0 T ok135)))) (Book.pair 140 (Book.pair 138 (Book.pair 137 (one0 T ok136) (one0 T ok137)) (Book.pair 139 (one0 T ok138) (one0 T ok139))) (Book.pair 142 (Book.pair 141 (one0 T ok140) (one0 T ok141)) (Book.pair 143 (one0 T ok142) (one0 T ok143)))))
def planS144 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true]⟩
private theorem ok144 : planOK 5 g144 planS144 = true := by decide +kernel
def planS145 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 true]⟩
private theorem ok145 : planOK 5 g145 planS145 = true := by decide +kernel
def planS146 : Plan := ⟨0,2,0,[.root,.stem 1 0,.stem 1 1,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok146 : planOK 5 g146 planS146 = true := by decide +kernel
def planS147 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok147 : planOK 5 g147 planS147 = true := by decide +kernel
def planS148 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 1 false]⟩
private theorem ok148 : planOK 5 g148 planS148 = true := by decide +kernel
def planS149 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok149 : planOK 5 g149 planS149 = true := by decide +kernel
def planS150 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok150 : planOK 5 g150 planS150 = true := by decide +kernel
def planS151 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok151 : planOK 5 g151 planS151 = true := by decide +kernel
def planS152 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok152 : planOK 5 g152 planS152 = true := by decide +kernel
def planS153 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok153 : planOK 5 g153 planS153 = true := by decide +kernel
def planS154 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok154 : planOK 5 g154 planS154 = true := by decide +kernel
def planS155 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 true]⟩
private theorem ok155 : planOK 5 g155 planS155 = true := by decide +kernel
def planS156 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok156 : planOK 5 g156 planS156 = true := by decide +kernel
def planS157 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok157 : planOK 5 g157 planS157 = true := by decide +kernel
def planS158 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok158 : planOK 5 g158 planS158 = true := by decide +kernel
def planS159 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok159 : planOK 5 g159 planS159 = true := by decide +kernel
theorem sym144 (T : Triangle) : part144.done (Solved 5 T (goal T 5)) :=
  (Book.pair 152 (Book.pair 148 (Book.pair 146 (Book.pair 145 (one0 T ok144) (one0 T ok145)) (Book.pair 147 (one0 T ok146) (one0 T ok147))) (Book.pair 150 (Book.pair 149 (one0 T ok148) (one0 T ok149)) (Book.pair 151 (one0 T ok150) (one0 T ok151)))) (Book.pair 156 (Book.pair 154 (Book.pair 153 (one0 T ok152) (one0 T ok153)) (Book.pair 155 (one0 T ok154) (one0 T ok155))) (Book.pair 158 (Book.pair 157 (one0 T ok156) (one0 T ok157)) (Book.pair 159 (one0 T ok158) (one0 T ok159)))))
def planS160 : Plan := ⟨3,0,1,[.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1]⟩
private theorem ok160 : planOK 5 g160 planS160 = true := by decide +kernel
def planS161 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true]⟩
private theorem ok161 : planOK 5 g161 planS161 = true := by decide +kernel
def planS162 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 false]⟩
private theorem ok162 : planOK 5 g162 planS162 = true := by decide +kernel
def planS163 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 1 false]⟩
private theorem ok163 : planOK 5 g163 planS163 = true := by decide +kernel
def planS164 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 false]⟩
private theorem ok164 : planOK 5 g164 planS164 = true := by decide +kernel
def planS165 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok165 : planOK 5 g165 planS165 = true := by decide +kernel
def planS166 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok166 : planOK 5 g166 planS166 = true := by decide +kernel
def planS167 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok167 : planOK 5 g167 planS167 = true := by decide +kernel
def planS168 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok168 : planOK 5 g168 planS168 = true := by decide +kernel
def planS169 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok169 : planOK 5 g169 planS169 = true := by decide +kernel
def planS170 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok170 : planOK 5 g170 planS170 = true := by decide +kernel
def planS171 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok171 : planOK 5 g171 planS171 = true := by decide +kernel
def planS172 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok172 : planOK 5 g172 planS172 = true := by decide +kernel
def planS173 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok173 : planOK 5 g173 planS173 = true := by decide +kernel
def planS174 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true]⟩
private theorem ok174 : planOK 5 g174 planS174 = true := by decide +kernel
def planS175 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 1 true]⟩
private theorem ok175 : planOK 5 g175 planS175 = true := by decide +kernel
theorem sym160 (T : Triangle) : part160.done (Solved 5 T (goal T 5)) :=
  (Book.pair 168 (Book.pair 164 (Book.pair 162 (Book.pair 161 (one0 T ok160) (one0 T ok161)) (Book.pair 163 (one0 T ok162) (one0 T ok163))) (Book.pair 166 (Book.pair 165 (one0 T ok164) (one0 T ok165)) (Book.pair 167 (one0 T ok166) (one0 T ok167)))) (Book.pair 172 (Book.pair 170 (Book.pair 169 (one0 T ok168) (one0 T ok169)) (Book.pair 171 (one0 T ok170) (one0 T ok171))) (Book.pair 174 (Book.pair 173 (one0 T ok172) (one0 T ok173)) (Book.pair 175 (one0 T ok174) (one0 T ok175)))))
def planS176 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true]⟩
private theorem ok176 : planOK 5 g176 planS176 = true := by decide +kernel
def planS177 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok177 : planOK 5 g177 planS177 = true := by decide +kernel
def planS178 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok178 : planOK 5 g178 planS178 = true := by decide +kernel
def planS179 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok179 : planOK 5 g179 planS179 = true := by decide +kernel
def planS180 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok180 : planOK 5 g180 planS180 = true := by decide +kernel
def planS181 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok181 : planOK 5 g181 planS181 = true := by decide +kernel
def planS182 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok182 : planOK 5 g182 planS182 = true := by decide +kernel
def planS183 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok183 : planOK 5 g183 planS183 = true := by decide +kernel
def planS184 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok184 : planOK 5 g184 planS184 = true := by decide +kernel
def planS185 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok185 : planOK 5 g185 planS185 = true := by decide +kernel
def planS186 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok186 : planOK 5 g186 planS186 = true := by decide +kernel
def planS187 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok187 : planOK 5 g187 planS187 = true := by decide +kernel
def planS188 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok188 : planOK 5 g188 planS188 = true := by decide +kernel
def planS189 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok189 : planOK 5 g189 planS189 = true := by decide +kernel
def planS190 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok190 : planOK 5 g190 planS190 = true := by decide +kernel
def planS191 : Plan := ⟨3,1,0,[.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1]⟩
private theorem ok191 : planOK 5 g191 planS191 = true := by decide +kernel
theorem sym176 (T : Triangle) : part176.done (Solved 5 T (goal T 5)) :=
  (Book.pair 184 (Book.pair 180 (Book.pair 178 (Book.pair 177 (one0 T ok176) (one0 T ok177)) (Book.pair 179 (one0 T ok178) (one0 T ok179))) (Book.pair 182 (Book.pair 181 (one0 T ok180) (one0 T ok181)) (Book.pair 183 (one0 T ok182) (one0 T ok183)))) (Book.pair 188 (Book.pair 186 (Book.pair 185 (one0 T ok184) (one0 T ok185)) (Book.pair 187 (one0 T ok186) (one0 T ok187))) (Book.pair 190 (Book.pair 189 (one0 T ok188) (one0 T ok189)) (Book.pair 191 (one0 T ok190) (one0 T ok191)))))
def planS192 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false]⟩
private theorem ok192 : planOK 5 g192 planS192 = true := by decide +kernel
def planS193 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false]⟩
private theorem ok193 : planOK 5 g193 planS193 = true := by decide +kernel
def planS194 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok194 : planOK 5 g194 planS194 = true := by decide +kernel
def planS195 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok195 : planOK 5 g195 planS195 = true := by decide +kernel
def planS196 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false]⟩
private theorem ok196 : planOK 5 g196 planS196 = true := by decide +kernel
def planS197 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true]⟩
private theorem ok197 : planOK 5 g197 planS197 = true := by decide +kernel
def planS198 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 true]⟩
private theorem ok198 : planOK 5 g198 planS198 = true := by decide +kernel
def planS199 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false]⟩
private theorem ok199 : planOK 5 g199 planS199 = true := by decide +kernel
def planS200 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok200 : planOK 5 g200 planS200 = true := by decide +kernel
def planS201 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok201 : planOK 5 g201 planS201 = true := by decide +kernel
def planS202 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 0 0 true]⟩
private theorem ok202 : planOK 5 g202 planS202 = true := by decide +kernel
def planS203 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok203 : planOK 5 g203 planS203 = true := by decide +kernel
def planS204 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok204 : planOK 5 g204 planS204 = true := by decide +kernel
def planS205 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok205 : planOK 5 g205 planS205 = true := by decide +kernel
def planS206 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok206 : planOK 5 g206 planS206 = true := by decide +kernel
def planS207 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok207 : planOK 5 g207 planS207 = true := by decide +kernel
theorem sym192 (T : Triangle) : part192.done (Solved 5 T (goal T 5)) :=
  (Book.pair 200 (Book.pair 196 (Book.pair 194 (Book.pair 193 (one0 T ok192) (one0 T ok193)) (Book.pair 195 (one0 T ok194) (one0 T ok195))) (Book.pair 198 (Book.pair 197 (one0 T ok196) (one0 T ok197)) (Book.pair 199 (one0 T ok198) (one0 T ok199)))) (Book.pair 204 (Book.pair 202 (Book.pair 201 (one0 T ok200) (one0 T ok201)) (Book.pair 203 (one0 T ok202) (one0 T ok203))) (Book.pair 206 (Book.pair 205 (one0 T ok204) (one0 T ok205)) (Book.pair 207 (one0 T ok206) (one0 T ok207)))))
def planS208 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok208 : planOK 5 g208 planS208 = true := by decide +kernel
def planS209 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok209 : planOK 5 g209 planS209 = true := by decide +kernel
def planS210 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok210 : planOK 5 g210 planS210 = true := by decide +kernel
def planS211 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok211 : planOK 5 g211 planS211 = true := by decide +kernel
def planS212 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok212 : planOK 5 g212 planS212 = true := by decide +kernel
def planS213 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok213 : planOK 5 g213 planS213 = true := by decide +kernel
def planS214 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok214 : planOK 5 g214 planS214 = true := by decide +kernel
def planS215 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok215 : planOK 5 g215 planS215 = true := by decide +kernel
def planS216 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok216 : planOK 5 g216 planS216 = true := by decide +kernel
def planS217 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok217 : planOK 5 g217 planS217 = true := by decide +kernel
def planS218 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok218 : planOK 5 g218 planS218 = true := by decide +kernel
def planS219 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok219 : planOK 5 g219 planS219 = true := by decide +kernel
def planS220 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok220 : planOK 5 g220 planS220 = true := by decide +kernel
def planS221 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok221 : planOK 5 g221 planS221 = true := by decide +kernel
def planS222 : Plan := ⟨4,0,0,[.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1]⟩
private theorem ok222 : planOK 5 g222 planS222 = true := by decide +kernel
def planS223 : Plan := ⟨3,0,0,[.root,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false]⟩
private theorem ok223 : planOK 5 g223 planS223 = true := by decide +kernel
theorem sym208 (T : Triangle) : part208.done (Solved 5 T (goal T 5)) :=
  (Book.pair 216 (Book.pair 212 (Book.pair 210 (Book.pair 209 (one0 T ok208) (one0 T ok209)) (Book.pair 211 (one0 T ok210) (one0 T ok211))) (Book.pair 214 (Book.pair 213 (one0 T ok212) (one0 T ok213)) (Book.pair 215 (one0 T ok214) (one0 T ok215)))) (Book.pair 220 (Book.pair 218 (Book.pair 217 (one0 T ok216) (one0 T ok217)) (Book.pair 219 (one0 T ok218) (one0 T ok219))) (Book.pair 222 (Book.pair 221 (one0 T ok220) (one0 T ok221)) (Book.pair 223 (one0 T ok222) (one0 T ok223)))))
def planS224 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false]⟩
private theorem ok224 : planOK 5 g224 planS224 = true := by decide +kernel
def planS225 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false]⟩
private theorem ok225 : planOK 5 g225 planS225 = true := by decide +kernel
def planS226 : Plan := ⟨2,0,0,[.root,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok226 : planOK 5 g226 planS226 = true := by decide +kernel
def planS227 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok227 : planOK 5 g227 planS227 = true := by decide +kernel
def planS228 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 false]⟩
private theorem ok228 : planOK 5 g228 planS228 = true := by decide +kernel
def planS229 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok229 : planOK 5 g229 planS229 = true := by decide +kernel
def planS230 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok230 : planOK 5 g230 planS230 = true := by decide +kernel
def planS231 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok231 : planOK 5 g231 planS231 = true := by decide +kernel
def planS232 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok232 : planOK 5 g232 planS232 = true := by decide +kernel
def planS233 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok233 : planOK 5 g233 planS233 = true := by decide +kernel
def planS234 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok234 : planOK 5 g234 planS234 = true := by decide +kernel
def planS235 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok235 : planOK 5 g235 planS235 = true := by decide +kernel
def planS236 : Plan := ⟨3,0,0,[.root,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 true]⟩
private theorem ok236 : planOK 5 g236 planS236 = true := by decide +kernel
def planS237 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 true]⟩
private theorem ok237 : planOK 5 g237 planS237 = true := by decide +kernel
def planS238 : Plan := ⟨3,0,0,[.root,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]⟩
private theorem ok238 : planOK 5 g238 planS238 = true := by decide +kernel
def planS239 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok239 : planOK 5 g239 planS239 = true := by decide +kernel
theorem sym224 (T : Triangle) : part224.done (Solved 5 T (goal T 5)) :=
  (Book.pair 232 (Book.pair 228 (Book.pair 226 (Book.pair 225 (one0 T ok224) (one0 T ok225)) (Book.pair 227 (one0 T ok226) (one0 T ok227))) (Book.pair 230 (Book.pair 229 (one0 T ok228) (one0 T ok229)) (Book.pair 231 (one0 T ok230) (one0 T ok231)))) (Book.pair 236 (Book.pair 234 (Book.pair 233 (one0 T ok232) (one0 T ok233)) (Book.pair 235 (one0 T ok234) (one0 T ok235))) (Book.pair 238 (Book.pair 237 (one0 T ok236) (one0 T ok237)) (Book.pair 239 (one0 T ok238) (one0 T ok239)))))
def planS240 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 true]⟩
private theorem ok240 : planOK 5 g240 planS240 = true := by decide +kernel
def planS241 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 0 true]⟩
private theorem ok241 : planOK 5 g241 planS241 = true := by decide +kernel
def planS242 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 true]⟩
private theorem ok242 : planOK 5 g242 planS242 = true := by decide +kernel
def planS243 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok243 : planOK 5 g243 planS243 = true := by decide +kernel
def planS244 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok244 : planOK 5 g244 planS244 = true := by decide +kernel
def planS245 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok245 : planOK 5 g245 planS245 = true := by decide +kernel
def planS246 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok246 : planOK 5 g246 planS246 = true := by decide +kernel
def planS247 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok247 : planOK 5 g247 planS247 = true := by decide +kernel
def planS248 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok248 : planOK 5 g248 planS248 = true := by decide +kernel
def planS249 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok249 : planOK 5 g249 planS249 = true := by decide +kernel
def planS250 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok250 : planOK 5 g250 planS250 = true := by decide +kernel
def planS251 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok251 : planOK 5 g251 planS251 = true := by decide +kernel
def planS252 : Plan := ⟨2,0,0,[.root,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok252 : planOK 5 g252 planS252 = true := by decide +kernel
def planS253 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok253 : planOK 5 g253 planS253 = true := by decide +kernel
def planS254 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 1 true]⟩
private theorem ok254 : planOK 5 g254 planS254 = true := by decide +kernel
def planS255 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok255 : planOK 5 g255 planS255 = true := by decide +kernel
theorem sym240 (T : Triangle) : part240.done (Solved 5 T (goal T 5)) :=
  (Book.pair 248 (Book.pair 244 (Book.pair 242 (Book.pair 241 (one0 T ok240) (one0 T ok241)) (Book.pair 243 (one0 T ok242) (one0 T ok243))) (Book.pair 246 (Book.pair 245 (one0 T ok244) (one0 T ok245)) (Book.pair 247 (one0 T ok246) (one0 T ok247)))) (Book.pair 252 (Book.pair 250 (Book.pair 249 (one0 T ok248) (one0 T ok249)) (Book.pair 251 (one0 T ok250) (one0 T ok251))) (Book.pair 254 (Book.pair 253 (one0 T ok252) (one0 T ok253)) (Book.pair 255 (one0 T ok254) (one0 T ok255)))))
def planS256 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok256 : planOK 5 g256 planS256 = true := by decide +kernel
def planS257 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok257 : planOK 5 g257 planS257 = true := by decide +kernel
def planS258 : Plan := ⟨2,0,0,[.root,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok258 : planOK 5 g258 planS258 = true := by decide +kernel
def planS259 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok259 : planOK 5 g259 planS259 = true := by decide +kernel
def planS260 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok260 : planOK 5 g260 planS260 = true := by decide +kernel
def planS261 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 false]⟩
private theorem ok261 : planOK 5 g261 planS261 = true := by decide +kernel
def planS262 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok262 : planOK 5 g262 planS262 = true := by decide +kernel
def planS263 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok263 : planOK 5 g263 planS263 = true := by decide +kernel
def planS264 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok264 : planOK 5 g264 planS264 = true := by decide +kernel
def planS265 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok265 : planOK 5 g265 planS265 = true := by decide +kernel
def planS266 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok266 : planOK 5 g266 planS266 = true := by decide +kernel
def planS267 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok267 : planOK 5 g267 planS267 = true := by decide +kernel
def planS268 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok268 : planOK 5 g268 planS268 = true := by decide +kernel
def planS269 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok269 : planOK 5 g269 planS269 = true := by decide +kernel
def planS270 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok270 : planOK 5 g270 planS270 = true := by decide +kernel
def planS271 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok271 : planOK 5 g271 planS271 = true := by decide +kernel
theorem sym256 (T : Triangle) : part256.done (Solved 5 T (goal T 5)) :=
  (Book.pair 264 (Book.pair 260 (Book.pair 258 (Book.pair 257 (one0 T ok256) (one0 T ok257)) (Book.pair 259 (one0 T ok258) (one0 T ok259))) (Book.pair 262 (Book.pair 261 (one0 T ok260) (one0 T ok261)) (Book.pair 263 (one0 T ok262) (one0 T ok263)))) (Book.pair 268 (Book.pair 266 (Book.pair 265 (one0 T ok264) (one0 T ok265)) (Book.pair 267 (one0 T ok266) (one0 T ok267))) (Book.pair 270 (Book.pair 269 (one0 T ok268) (one0 T ok269)) (Book.pair 271 (one0 T ok270) (one0 T ok271)))))
def planS272 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok272 : planOK 5 g272 planS272 = true := by decide +kernel
def planS273 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok273 : planOK 5 g273 planS273 = true := by decide +kernel
def planS274 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok274 : planOK 5 g274 planS274 = true := by decide +kernel
def planS275 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok275 : planOK 5 g275 planS275 = true := by decide +kernel
def planS276 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok276 : planOK 5 g276 planS276 = true := by decide +kernel
def planS277 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok277 : planOK 5 g277 planS277 = true := by decide +kernel
def planS278 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok278 : planOK 5 g278 planS278 = true := by decide +kernel
theorem sym272 (T : Triangle) : part272.done (Solved 5 T (goal T 5)) :=
  (Book.pair 275 (Book.pair 273 (one0 T ok272) (Book.pair 274 (one0 T ok273) (one0 T ok274))) (Book.pair 277 (Book.pair 276 (one0 T ok275) (one0 T ok276)) (Book.pair 278 (one0 T ok277) (one0 T ok278))))

end MelissenBridge.Graphs.C5
