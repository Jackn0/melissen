import T.Bills
import T.Tab7.Book

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C7
open Malfatti Coding Coding.Tab7
open MelissenBridge.Model MelissenBridge.Further
private def label0 : List Mark := [.root,.stem 2 5,.stem 2 0,.stem 2 4,.stem 2 1,.stem 2 3,.stem 2 2]
private def right0 : List Mark := [.root,.stem 2 5,.stem 2 0,.stem 2 4,.stem 2 1,.stem 2 3,.stem 2 2]
private theorem ok0 : backed 7 g0 label0 right0 = true := by decide +kernel
private def label1 : List Mark := [.root,.stem 2 4,.stem 2 0,.stem 2 3,.stem 2 1,.stem 2 2,.stem 1 0]
private def right1 : List Mark := [.root,.stem 2 4,.stem 2 0,.stem 2 3,.stem 2 1,.stem 2 2,.stem 1 0]
private theorem ok1 : backed 7 g1 label1 right1 = true := by decide +kernel
private def label2 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 2,.stem 2 4,.stem 2 3,.aux 2 4 false]
private def right2 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 2,.stem 2 4,.stem 2 3,.aux 2 0 true]
private theorem ok2 : backed 7 g2 label2 right2 = true := by decide +kernel
private def label3 : List Mark := [.root,.stem 2 4,.stem 2 0,.stem 2 3,.stem 2 1,.stem 2 2,.aux 2 2 false]
private def right3 : List Mark := [.root,.stem 2 4,.stem 2 0,.stem 2 3,.stem 2 1,.stem 2 2,.aux 2 0 true]
private theorem ok3 : backed 7 g3 label3 right3 = true := by decide +kernel
private def label4 : List Mark := [.root,.stem 2 4,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.aux 2 3 false]
private def right4 : List Mark := [.root,.stem 2 4,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.aux 2 0 true]
private theorem ok4 : backed 7 g4 label4 right4 = true := by decide +kernel
private def label5 : List Mark := [.root,.stem 2 4,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 1 false]
private def right5 : List Mark := [.root,.stem 2 4,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true]
private theorem ok5 : backed 7 g5 label5 right5 = true := by decide +kernel
private def label6 : List Mark := [.root,.stem 2 4,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 false]
private def right6 : List Mark := [.root,.stem 2 4,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true]
private theorem ok6 : backed 7 g6 label6 right6 = true := by decide +kernel
private def label7 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 1,.stem 1 0]
private def right7 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 1,.stem 1 0]
private theorem ok7 : backed 7 g7 label7 right7 = true := by decide +kernel
private def label8 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.stem 1 0,.aux 2 3 false]
private def right8 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.stem 1 0,.aux 2 0 true]
private theorem ok8 : backed 7 g8 label8 right8 = true := by decide +kernel
private def label9 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 1 0 true]
private def right9 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 1 0 true]
private theorem ok9 : backed 7 g9 label9 right9 = true := by decide +kernel
private def label10 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 2 2 false]
private def right10 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 2 0 true]
private theorem ok10 : backed 7 g10 label10 right10 = true := by decide +kernel
private def label11 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 1 false]
private def right11 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true]
private theorem ok11 : backed 7 g11 label11 right11 = true := by decide +kernel
private def label12 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false]
private def right12 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true]
private theorem ok12 : backed 7 g12 label12 right12 = true := by decide +kernel
private def label13 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 2,.stem 2 3,.aux 2 3 false,.aux 2 3 false]
private def right13 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 2,.stem 2 3,.aux 2 0 true,.aux 2 0 false]
private theorem ok13 : backed 7 g13 label13 right13 = true := by decide +kernel
private def label14 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.aux 2 3 false,.aux 2 3 false]
private def right14 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.aux 2 0 true,.aux 2 0 false]
private theorem ok14 : backed 7 g14 label14 right14 = true := by decide +kernel
private def label15 : List Mark := [.root,.stem 2 0,.stem 2 3,.stem 2 1,.stem 2 2,.aux 2 3 false,.aux 2 2 false]
private def right15 : List Mark := [.root,.stem 2 0,.stem 2 3,.stem 2 1,.stem 2 2,.aux 2 0 true,.aux 2 0 false]
private theorem ok15 : backed 7 g15 label15 right15 = true := by decide +kernel
theorem sym0 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part0.done (Solved 7 T B) :=
  (Book.pair 8 (Book.pair 4 (Book.pair 2 (Book.pair 1 (by_marks (by decide) h ok0) (by_marks (by decide) h ok1)) (Book.pair 3 (by_marks (by decide) h ok2) (by_marks (by decide) h ok3))) (Book.pair 6 (Book.pair 5 (by_marks (by decide) h ok4) (by_marks (by decide) h ok5)) (Book.pair 7 (by_marks (by decide) h ok6) (by_marks (by decide) h ok7)))) (Book.pair 12 (Book.pair 10 (Book.pair 9 (by_marks (by decide) h ok8) (by_marks (by decide) h ok9)) (Book.pair 11 (by_marks (by decide) h ok10) (by_marks (by decide) h ok11))) (Book.pair 14 (Book.pair 13 (by_marks (by decide) h ok12) (by_marks (by decide) h ok13)) (Book.pair 15 (by_marks (by decide) h ok14) (by_marks (by decide) h ok15)))))
private def label16 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 false,.aux 2 2 false]
private def right16 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok16 : backed 7 g16 label16 right16 = true := by decide +kernel
private def label17 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 3 false,.aux 2 1 false]
private def right17 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok17 : backed 7 g17 label17 right17 = true := by decide +kernel
private def label18 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 1 false,.aux 2 2 false]
private def right18 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok18 : backed 7 g18 label18 right18 = true := by decide +kernel
private def label19 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 2 false,.aux 2 2 false]
private def right19 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok19 : backed 7 g19 label19 right19 = true := by decide +kernel
private def label20 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 1,.stem 2 2,.aux 2 2 false,.aux 2 2 false]
private def right20 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 1,.stem 2 2,.aux 2 0 true,.aux 2 0 false]
private theorem ok20 : backed 7 g20 label20 right20 = true := by decide +kernel
private def label21 : List Mark := [.root,.stem 2 1,.stem 2 3,.stem 2 0,.stem 2 2,.aux 2 0 false,.aux 2 3 false]
private def right21 : List Mark := [.root,.stem 2 1,.stem 2 3,.stem 2 0,.stem 2 2,.aux 2 0 true,.aux 2 0 false]
private theorem ok21 : backed 7 g21 label21 right21 = true := by decide +kernel
private def label22 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 1 false,.aux 2 1 false]
private def right22 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok22 : backed 7 g22 label22 right22 = true := by decide +kernel
private def label23 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 false]
private def right23 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok23 : backed 7 g23 label23 right23 = true := by decide +kernel
private def label24 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 1 false]
private def right24 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok24 : backed 7 g24 label24 right24 = true := by decide +kernel
private def label25 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 false]
private def right25 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok25 : backed 7 g25 label25 right25 = true := by decide +kernel
private def label26 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 1 false,.aux 2 1 false]
private def right26 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok26 : backed 7 g26 label26 right26 = true := by decide +kernel
private def label27 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 2,.stem 1 0,.stem 1 1]
private def right27 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 2,.stem 1 0,.stem 1 1]
private theorem ok27 : backed 7 g27 label27 right27 = true := by decide +kernel
private def label28 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 1,.stem 1 0,.aux 2 2 false]
private def right28 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 1,.stem 1 0,.aux 2 0 true]
private theorem ok28 : backed 7 g28 label28 right28 = true := by decide +kernel
private def label29 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 1,.stem 1 0,.aux 1 0 true]
private def right29 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 1,.stem 1 0,.aux 1 0 true]
private theorem ok29 : backed 7 g29 label29 right29 = true := by decide +kernel
private def label30 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 1,.stem 1 0,.aux 2 1 false]
private def right30 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 1,.stem 1 0,.aux 2 0 true]
private theorem ok30 : backed 7 g30 label30 right30 = true := by decide +kernel
private def label31 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 1,.stem 1 0,.aux 1 1 true]
private def right31 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 1,.stem 1 0,.aux 1 0 true]
private theorem ok31 : backed 7 g31 label31 right31 = true := by decide +kernel
theorem sym16 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part16.done (Solved 7 T B) :=
  (Book.pair 24 (Book.pair 20 (Book.pair 18 (Book.pair 17 (by_marks (by decide) h ok16) (by_marks (by decide) h ok17)) (Book.pair 19 (by_marks (by decide) h ok18) (by_marks (by decide) h ok19))) (Book.pair 22 (Book.pair 21 (by_marks (by decide) h ok20) (by_marks (by decide) h ok21)) (Book.pair 23 (by_marks (by decide) h ok22) (by_marks (by decide) h ok23)))) (Book.pair 28 (Book.pair 26 (Book.pair 25 (by_marks (by decide) h ok24) (by_marks (by decide) h ok25)) (Book.pair 27 (by_marks (by decide) h ok26) (by_marks (by decide) h ok27))) (Book.pair 30 (Book.pair 29 (by_marks (by decide) h ok28) (by_marks (by decide) h ok29)) (Book.pair 31 (by_marks (by decide) h ok30) (by_marks (by decide) h ok31)))))
private def label32 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false]
private def right32 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true]
private theorem ok32 : backed 7 g32 label32 right32 = true := by decide +kernel
private def label33 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 2 2 false]
private def right33 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true]
private theorem ok33 : backed 7 g33 label33 right33 = true := by decide +kernel
private def label34 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 2,.stem 1 0,.aux 2 2 false,.aux 2 2 false]
private def right34 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 2,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok34 : backed 7 g34 label34 right34 = true := by decide +kernel
private def label35 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 2 2 false,.aux 2 2 false]
private def right35 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok35 : backed 7 g35 label35 right35 = true := by decide +kernel
private def label36 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true]
private def right36 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok36 : backed 7 g36 label36 right36 = true := by decide +kernel
private def label37 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 false,.aux 2 2 false]
private def right37 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok37 : backed 7 g37 label37 right37 = true := by decide +kernel
private def label38 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 2 1 false]
private def right38 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true]
private theorem ok38 : backed 7 g38 label38 right38 = true := by decide +kernel
private def label39 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true]
private def right39 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok39 : backed 7 g39 label39 right39 = true := by decide +kernel
private def label40 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 2 false,.aux 2 1 false]
private def right40 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok40 : backed 7 g40 label40 right40 = true := by decide +kernel
private def label41 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 1 false,.aux 2 1 false]
private def right41 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok41 : backed 7 g41 label41 right41 = true := by decide +kernel
private def label42 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 true]
private def right42 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok42 : backed 7 g42 label42 right42 = true := by decide +kernel
private def label43 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false]
private def right43 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok43 : backed 7 g43 label43 right43 = true := by decide +kernel
private def label44 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 1 false]
private def right44 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok44 : backed 7 g44 label44 right44 = true := by decide +kernel
private def label45 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false]
private def right45 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok45 : backed 7 g45 label45 right45 = true := by decide +kernel
private def label46 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 false,.aux 2 1 false]
private def right46 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok46 : backed 7 g46 label46 right46 = true := by decide +kernel
private def label47 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1]
private def right47 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1]
private theorem ok47 : backed 7 g47 label47 right47 = true := by decide +kernel
theorem sym32 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part32.done (Solved 7 T B) :=
  (Book.pair 40 (Book.pair 36 (Book.pair 34 (Book.pair 33 (by_marks (by decide) h ok32) (by_marks (by decide) h ok33)) (Book.pair 35 (by_marks (by decide) h ok34) (by_marks (by decide) h ok35))) (Book.pair 38 (Book.pair 37 (by_marks (by decide) h ok36) (by_marks (by decide) h ok37)) (Book.pair 39 (by_marks (by decide) h ok38) (by_marks (by decide) h ok39)))) (Book.pair 44 (Book.pair 42 (Book.pair 41 (by_marks (by decide) h ok40) (by_marks (by decide) h ok41)) (Book.pair 43 (by_marks (by decide) h ok42) (by_marks (by decide) h ok43))) (Book.pair 46 (Book.pair 45 (by_marks (by decide) h ok44) (by_marks (by decide) h ok45)) (Book.pair 47 (by_marks (by decide) h ok46) (by_marks (by decide) h ok47)))))
private def label48 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true]
private def right48 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true]
private theorem ok48 : backed 7 g48 label48 right48 = true := by decide +kernel
private def label49 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 false]
private def right49 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 true]
private theorem ok49 : backed 7 g49 label49 right49 = true := by decide +kernel
private def label50 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 1 false]
private def right50 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 true]
private theorem ok50 : backed 7 g50 label50 right50 = true := by decide +kernel
private def label51 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true]
private def right51 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true]
private theorem ok51 : backed 7 g51 label51 right51 = true := by decide +kernel
private def label52 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true]
private def right52 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true]
private theorem ok52 : backed 7 g52 label52 right52 = true := by decide +kernel
private def label53 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 1 1,.stem 1 0,.aux 2 1 false,.aux 2 1 false]
private def right53 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok53 : backed 7 g53 label53 right53 = true := by decide +kernel
private def label54 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 true]
private def right54 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok54 : backed 7 g54 label54 right54 = true := by decide +kernel
private def label55 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 0 true]
private def right55 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok55 : backed 7 g55 label55 right55 = true := by decide +kernel
private def label56 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 2 0 false]
private def right56 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok56 : backed 7 g56 label56 right56 = true := by decide +kernel
private def label57 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true]
private def right57 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok57 : backed 7 g57 label57 right57 = true := by decide +kernel
private def label58 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 2 1 false]
private def right58 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok58 : backed 7 g58 label58 right58 = true := by decide +kernel
private def label59 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 1 false]
private def right59 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true]
private theorem ok59 : backed 7 g59 label59 right59 = true := by decide +kernel
private def label60 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 1 true]
private def right60 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok60 : backed 7 g60 label60 right60 = true := by decide +kernel
private def label61 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 true]
private def right61 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok61 : backed 7 g61 label61 right61 = true := by decide +kernel
private def label62 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 2 0 false]
private def right62 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok62 : backed 7 g62 label62 right62 = true := by decide +kernel
private def label63 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true]
private def right63 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok63 : backed 7 g63 label63 right63 = true := by decide +kernel
theorem sym48 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part48.done (Solved 7 T B) :=
  (Book.pair 56 (Book.pair 52 (Book.pair 50 (Book.pair 49 (by_marks (by decide) h ok48) (by_marks (by decide) h ok49)) (Book.pair 51 (by_marks (by decide) h ok50) (by_marks (by decide) h ok51))) (Book.pair 54 (Book.pair 53 (by_marks (by decide) h ok52) (by_marks (by decide) h ok53)) (Book.pair 55 (by_marks (by decide) h ok54) (by_marks (by decide) h ok55)))) (Book.pair 60 (Book.pair 58 (Book.pair 57 (by_marks (by decide) h ok56) (by_marks (by decide) h ok57)) (Book.pair 59 (by_marks (by decide) h ok58) (by_marks (by decide) h ok59))) (Book.pair 62 (Book.pair 61 (by_marks (by decide) h ok60) (by_marks (by decide) h ok61)) (Book.pair 63 (by_marks (by decide) h ok62) (by_marks (by decide) h ok63)))))
private def label64 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 1 false,.aux 1 1 true]
private def right64 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok64 : backed 7 g64 label64 right64 = true := by decide +kernel
private def label65 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 1 false,.aux 2 1 false]
private def right65 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok65 : backed 7 g65 label65 right65 = true := by decide +kernel
private def label66 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true]
private def right66 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok66 : backed 7 g66 label66 right66 = true := by decide +kernel
private def label67 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 2 1 false,.aux 2 1 false]
private def right67 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok67 : backed 7 g67 label67 right67 = true := by decide +kernel
private def label68 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.aux 1 0 true]
private def right68 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok68 : backed 7 g68 label68 right68 = true := by decide +kernel
private def label69 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 false,.aux 2 0 false]
private def right69 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok69 : backed 7 g69 label69 right69 = true := by decide +kernel
private def label70 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.aux 2 1 false]
private def right70 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 2 0 false]
private theorem ok70 : backed 7 g70 label70 right70 = true := by decide +kernel
private def label71 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 1 false,.aux 1 0 true]
private def right71 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 1 0 false]
private theorem ok71 : backed 7 g71 label71 right71 = true := by decide +kernel
private def label72 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.aux 1 0 true]
private def right72 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok72 : backed 7 g72 label72 right72 = true := by decide +kernel
private def label73 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 false,.aux 2 0 false]
private def right73 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok73 : backed 7 g73 label73 right73 = true := by decide +kernel
private def label74 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 1 false,.aux 2 1 false]
private def right74 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok74 : backed 7 g74 label74 right74 = true := by decide +kernel
private def label75 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 false,.aux 1 0 true,.aux 1 0 true]
private def right75 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok75 : backed 7 g75 label75 right75 = true := by decide +kernel
private def label76 : List Mark := [.root,.stem 2 0,.stem 1 4,.stem 1 0,.stem 1 3,.stem 1 1,.stem 1 2]
private def right76 : List Mark := [.root,.stem 2 0,.stem 1 4,.stem 1 0,.stem 1 3,.stem 1 1,.stem 1 2]
private theorem ok76 : backed 7 g76 label76 right76 = true := by decide +kernel
private def label77 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 3 true]
private def right77 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 0 true]
private theorem ok77 : backed 7 g77 label77 right77 = true := by decide +kernel
private def label78 : List Mark := [.root,.stem 2 0,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 2 0 false]
private def right78 : List Mark := [.root,.stem 2 0,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 2 0 true]
private theorem ok78 : backed 7 g78 label78 right78 = true := by decide +kernel
private def label79 : List Mark := [.root,.stem 2 0,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true]
private def right79 : List Mark := [.root,.stem 2 0,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true]
private theorem ok79 : backed 7 g79 label79 right79 = true := by decide +kernel
theorem sym64 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part64.done (Solved 7 T B) :=
  (Book.pair 72 (Book.pair 68 (Book.pair 66 (Book.pair 65 (by_marks (by decide) h ok64) (by_marks (by decide) h ok65)) (Book.pair 67 (by_marks (by decide) h ok66) (by_marks (by decide) h ok67))) (Book.pair 70 (Book.pair 69 (by_marks (by decide) h ok68) (by_marks (by decide) h ok69)) (Book.pair 71 (by_marks (by decide) h ok70) (by_marks (by decide) h ok71)))) (Book.pair 76 (Book.pair 74 (Book.pair 73 (by_marks (by decide) h ok72) (by_marks (by decide) h ok73)) (Book.pair 75 (by_marks (by decide) h ok74) (by_marks (by decide) h ok75))) (Book.pair 78 (Book.pair 77 (by_marks (by decide) h ok76) (by_marks (by decide) h ok77)) (Book.pair 79 (by_marks (by decide) h ok78) (by_marks (by decide) h ok79)))))
private def label80 : List Mark := [.root,.stem 2 0,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true]
private def right80 : List Mark := [.root,.stem 2 0,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true]
private theorem ok80 : backed 7 g80 label80 right80 = true := by decide +kernel
private def label81 : List Mark := [.root,.stem 2 0,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true]
private def right81 : List Mark := [.root,.stem 2 0,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true]
private theorem ok81 : backed 7 g81 label81 right81 = true := by decide +kernel
private def label82 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 2 0 false,.aux 1 2 true]
private def right82 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 2 0 true,.aux 1 0 true]
private theorem ok82 : backed 7 g82 label82 right82 = true := by decide +kernel
private def label83 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 1,.stem 1 2,.aux 1 2 true,.aux 1 2 true]
private def right83 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 1,.stem 1 2,.aux 1 0 true,.aux 1 0 false]
private theorem ok83 : backed 7 g83 label83 right83 = true := by decide +kernel
private def label84 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true,.aux 1 2 true]
private def right84 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok84 : backed 7 g84 label84 right84 = true := by decide +kernel
private def label85 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 false,.aux 2 0 false]
private def right85 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok85 : backed 7 g85 label85 right85 = true := by decide +kernel
private def label86 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 false,.aux 1 1 true]
private def right86 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 true,.aux 1 0 true]
private theorem ok86 : backed 7 g86 label86 right86 = true := by decide +kernel
private def label87 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 2 true]
private def right87 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok87 : backed 7 g87 label87 right87 = true := by decide +kernel
private def label88 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 false,.aux 2 0 false]
private def right88 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok88 : backed 7 g88 label88 right88 = true := by decide +kernel
private def label89 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 2 true,.aux 1 1 true]
private def right89 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok89 : backed 7 g89 label89 right89 = true := by decide +kernel
private def label90 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 true]
private def right90 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok90 : backed 7 g90 label90 right90 = true := by decide +kernel
private def label91 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 0 true]
private def right91 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok91 : backed 7 g91 label91 right91 = true := by decide +kernel
private def label92 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true]
private def right92 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok92 : backed 7 g92 label92 right92 = true := by decide +kernel
private def label93 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 true]
private def right93 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok93 : backed 7 g93 label93 right93 = true := by decide +kernel
private def label94 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true]
private def right94 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok94 : backed 7 g94 label94 right94 = true := by decide +kernel
private def label95 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true]
private def right95 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok95 : backed 7 g95 label95 right95 = true := by decide +kernel
theorem sym80 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part80.done (Solved 7 T B) :=
  (Book.pair 88 (Book.pair 84 (Book.pair 82 (Book.pair 81 (by_marks (by decide) h ok80) (by_marks (by decide) h ok81)) (Book.pair 83 (by_marks (by decide) h ok82) (by_marks (by decide) h ok83))) (Book.pair 86 (Book.pair 85 (by_marks (by decide) h ok84) (by_marks (by decide) h ok85)) (Book.pair 87 (by_marks (by decide) h ok86) (by_marks (by decide) h ok87)))) (Book.pair 92 (Book.pair 90 (Book.pair 89 (by_marks (by decide) h ok88) (by_marks (by decide) h ok89)) (Book.pair 91 (by_marks (by decide) h ok90) (by_marks (by decide) h ok91))) (Book.pair 94 (Book.pair 93 (by_marks (by decide) h ok92) (by_marks (by decide) h ok93)) (Book.pair 95 (by_marks (by decide) h ok94) (by_marks (by decide) h ok95)))))
private def label96 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 1,.aux 2 0 false,.aux 1 1 true,.aux 1 1 true]
private def right96 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 1,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok96 : backed 7 g96 label96 right96 = true := by decide +kernel
private def label97 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.aux 1 0 true]
private def right97 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok97 : backed 7 g97 label97 right97 = true := by decide +kernel
private def label98 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 false,.aux 2 0 false]
private def right98 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok98 : backed 7 g98 label98 right98 = true := by decide +kernel
private def label99 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.aux 1 1 true]
private def right99 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok99 : backed 7 g99 label99 right99 = true := by decide +kernel
private def label100 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.aux 1 0 true]
private def right100 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok100 : backed 7 g100 label100 right100 = true := by decide +kernel
private def label101 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 false,.aux 2 0 false]
private def right101 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok101 : backed 7 g101 label101 right101 = true := by decide +kernel
private def label102 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 1 true,.aux 2 0 false]
private def right102 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 2 0 false]
private theorem ok102 : backed 7 g102 label102 right102 = true := by decide +kernel
private def label103 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 1 true,.aux 1 1 true]
private def right103 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok103 : backed 7 g103 label103 right103 = true := by decide +kernel
private def label104 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 1 true,.aux 2 0 false]
private def right104 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 2 0 false]
private theorem ok104 : backed 7 g104 label104 right104 = true := by decide +kernel
private def label105 : List Mark := [.root,.stem 1 5,.stem 1 0,.stem 1 4,.stem 1 1,.stem 1 3,.stem 1 2]
private def right105 : List Mark := [.root,.stem 1 5,.stem 1 0,.stem 1 4,.stem 1 1,.stem 1 3,.stem 1 2]
private theorem ok105 : backed 7 g105 label105 right105 = true := by decide +kernel
private def label106 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 2,.stem 1 4,.stem 1 3,.aux 1 4 true]
private def right106 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 2,.stem 1 4,.stem 1 3,.aux 1 0 true]
private theorem ok106 : backed 7 g106 label106 right106 = true := by decide +kernel
private def label107 : List Mark := [.root,.stem 1 4,.stem 1 0,.stem 1 3,.stem 1 1,.stem 1 2,.aux 1 2 true]
private def right107 : List Mark := [.root,.stem 1 4,.stem 1 0,.stem 1 3,.stem 1 1,.stem 1 2,.aux 1 0 true]
private theorem ok107 : backed 7 g107 label107 right107 = true := by decide +kernel
private def label108 : List Mark := [.root,.stem 1 4,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 3 true]
private def right108 : List Mark := [.root,.stem 1 4,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 0 true]
private theorem ok108 : backed 7 g108 label108 right108 = true := by decide +kernel
private def label109 : List Mark := [.root,.stem 1 4,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true]
private def right109 : List Mark := [.root,.stem 1 4,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true]
private theorem ok109 : backed 7 g109 label109 right109 = true := by decide +kernel
private def label110 : List Mark := [.root,.stem 1 4,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true]
private def right110 : List Mark := [.root,.stem 1 4,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true]
private theorem ok110 : backed 7 g110 label110 right110 = true := by decide +kernel
private def label111 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 2,.stem 1 3,.aux 1 3 true,.aux 1 3 true]
private def right111 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 2,.stem 1 3,.aux 1 0 true,.aux 1 0 false]
private theorem ok111 : backed 7 g111 label111 right111 = true := by decide +kernel
theorem sym96 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part96.done (Solved 7 T B) :=
  (Book.pair 104 (Book.pair 100 (Book.pair 98 (Book.pair 97 (by_marks (by decide) h ok96) (by_marks (by decide) h ok97)) (Book.pair 99 (by_marks (by decide) h ok98) (by_marks (by decide) h ok99))) (Book.pair 102 (Book.pair 101 (by_marks (by decide) h ok100) (by_marks (by decide) h ok101)) (Book.pair 103 (by_marks (by decide) h ok102) (by_marks (by decide) h ok103)))) (Book.pair 108 (Book.pair 106 (Book.pair 105 (by_marks (by decide) h ok104) (by_marks (by decide) h ok105)) (Book.pair 107 (by_marks (by decide) h ok106) (by_marks (by decide) h ok107))) (Book.pair 110 (Book.pair 109 (by_marks (by decide) h ok108) (by_marks (by decide) h ok109)) (Book.pair 111 (by_marks (by decide) h ok110) (by_marks (by decide) h ok111)))))
private def label112 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 3 true,.aux 1 3 true]
private def right112 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 0 true,.aux 1 0 false]
private theorem ok112 : backed 7 g112 label112 right112 = true := by decide +kernel
private def label113 : List Mark := [.root,.stem 1 0,.stem 1 3,.stem 1 1,.stem 1 2,.aux 1 3 true,.aux 1 2 true]
private def right113 : List Mark := [.root,.stem 1 0,.stem 1 3,.stem 1 1,.stem 1 2,.aux 1 0 true,.aux 1 0 false]
private theorem ok113 : backed 7 g113 label113 right113 = true := by decide +kernel
private def label114 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 2 true]
private def right114 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok114 : backed 7 g114 label114 right114 = true := by decide +kernel
private def label115 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 3 true,.aux 1 1 true]
private def right115 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok115 : backed 7 g115 label115 right115 = true := by decide +kernel
private def label116 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 1 true,.aux 1 2 true]
private def right116 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok116 : backed 7 g116 label116 right116 = true := by decide +kernel
private def label117 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true,.aux 1 2 true]
private def right117 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok117 : backed 7 g117 label117 right117 = true := by decide +kernel
private def label118 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 1,.stem 1 2,.aux 1 2 true,.aux 1 2 true]
private def right118 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 1,.stem 1 2,.aux 1 0 true,.aux 1 0 false]
private theorem ok118 : backed 7 g118 label118 right118 = true := by decide +kernel
private def label119 : List Mark := [.root,.stem 1 1,.stem 1 3,.stem 1 0,.stem 1 2,.aux 1 0 true,.aux 1 3 true]
private def right119 : List Mark := [.root,.stem 1 1,.stem 1 3,.stem 1 0,.stem 1 2,.aux 1 0 true,.aux 1 0 false]
private theorem ok119 : backed 7 g119 label119 right119 = true := by decide +kernel
private def label120 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 true]
private def right120 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok120 : backed 7 g120 label120 right120 = true := by decide +kernel
private def label121 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true]
private def right121 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok121 : backed 7 g121 label121 right121 = true := by decide +kernel
private def label122 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 true]
private def right122 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok122 : backed 7 g122 label122 right122 = true := by decide +kernel
private def label123 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true]
private def right123 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok123 : backed 7 g123 label123 right123 = true := by decide +kernel
private def label124 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true]
private def right124 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok124 : backed 7 g124 label124 right124 = true := by decide +kernel
private def label125 : List Mark := [.root,.stem 2 4,.stem 2 0,.stem 2 3,.stem 2 1,.stem 2 2,.stem 0 0]
private def right125 : List Mark := [.root,.stem 2 4,.stem 2 0,.stem 2 3,.stem 2 1,.stem 2 2,.stem 0 0]
private theorem ok125 : backed 7 g125 label125 right125 = true := by decide +kernel
private def label126 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 2,.stem 2 4,.stem 2 3,.aux 2 4 true]
private def right126 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 2,.stem 2 4,.stem 2 3,.aux 2 0 true]
private theorem ok126 : backed 7 g126 label126 right126 = true := by decide +kernel
private def label127 : List Mark := [.root,.stem 2 4,.stem 2 0,.stem 2 3,.stem 2 1,.stem 2 2,.aux 2 2 true]
private def right127 : List Mark := [.root,.stem 2 4,.stem 2 0,.stem 2 3,.stem 2 1,.stem 2 2,.aux 2 0 true]
private theorem ok127 : backed 7 g127 label127 right127 = true := by decide +kernel
theorem sym112 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part112.done (Solved 7 T B) :=
  (Book.pair 120 (Book.pair 116 (Book.pair 114 (Book.pair 113 (by_marks (by decide) h ok112) (by_marks (by decide) h ok113)) (Book.pair 115 (by_marks (by decide) h ok114) (by_marks (by decide) h ok115))) (Book.pair 118 (Book.pair 117 (by_marks (by decide) h ok116) (by_marks (by decide) h ok117)) (Book.pair 119 (by_marks (by decide) h ok118) (by_marks (by decide) h ok119)))) (Book.pair 124 (Book.pair 122 (Book.pair 121 (by_marks (by decide) h ok120) (by_marks (by decide) h ok121)) (Book.pair 123 (by_marks (by decide) h ok122) (by_marks (by decide) h ok123))) (Book.pair 126 (Book.pair 125 (by_marks (by decide) h ok124) (by_marks (by decide) h ok125)) (Book.pair 127 (by_marks (by decide) h ok126) (by_marks (by decide) h ok127)))))
private def label128 : List Mark := [.root,.stem 2 4,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.aux 2 3 true]
private def right128 : List Mark := [.root,.stem 2 4,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.aux 2 0 true]
private theorem ok128 : backed 7 g128 label128 right128 = true := by decide +kernel
private def label129 : List Mark := [.root,.stem 2 4,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 1 true]
private def right129 : List Mark := [.root,.stem 2 4,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true]
private theorem ok129 : backed 7 g129 label129 right129 = true := by decide +kernel
private def label130 : List Mark := [.root,.stem 2 4,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true]
private def right130 : List Mark := [.root,.stem 2 4,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true]
private theorem ok130 : backed 7 g130 label130 right130 = true := by decide +kernel
private def label131 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.stem 0 0]
private def right131 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.stem 0 0]
private theorem ok131 : backed 7 g131 label131 right131 = true := by decide +kernel
private def label132 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.stem 1 0,.aux 2 3 true]
private def right132 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.stem 1 0,.aux 2 0 true]
private theorem ok132 : backed 7 g132 label132 right132 = true := by decide +kernel
private def label133 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 2 2 true]
private def right133 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 2 0 true]
private theorem ok133 : backed 7 g133 label133 right133 = true := by decide +kernel
private def label134 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 1 true]
private def right134 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true]
private theorem ok134 : backed 7 g134 label134 right134 = true := by decide +kernel
private def label135 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true]
private def right135 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true]
private theorem ok135 : backed 7 g135 label135 right135 = true := by decide +kernel
private def label136 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.aux 2 3 false,.stem 0 0]
private def right136 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.aux 2 0 true,.stem 0 0]
private theorem ok136 : backed 7 g136 label136 right136 = true := by decide +kernel
private def label137 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 2 false,.stem 0 0]
private def right137 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.stem 0 0]
private theorem ok137 : backed 7 g137 label137 right137 = true := by decide +kernel
private def label138 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 1 false,.stem 0 0]
private def right138 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true,.stem 0 0]
private theorem ok138 : backed 7 g138 label138 right138 = true := by decide +kernel
private def label139 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0]
private def right139 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0]
private theorem ok139 : backed 7 g139 label139 right139 = true := by decide +kernel
private def label140 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.aux 2 3 false,.aux 2 3 true]
private def right140 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.aux 2 0 true,.aux 2 0 false]
private theorem ok140 : backed 7 g140 label140 right140 = true := by decide +kernel
private def label141 : List Mark := [.root,.stem 2 0,.stem 2 3,.stem 2 1,.stem 2 2,.aux 2 3 false,.aux 2 2 true]
private def right141 : List Mark := [.root,.stem 2 0,.stem 2 3,.stem 2 1,.stem 2 2,.aux 2 0 true,.aux 2 0 false]
private theorem ok141 : backed 7 g141 label141 right141 = true := by decide +kernel
private def label142 : List Mark := [.root,.stem 2 0,.stem 2 3,.stem 2 1,.stem 2 2,.aux 2 2 false,.aux 2 3 true]
private def right142 : List Mark := [.root,.stem 2 0,.stem 2 3,.stem 2 1,.stem 2 2,.aux 2 0 true,.aux 2 0 false]
private theorem ok142 : backed 7 g142 label142 right142 = true := by decide +kernel
private def label143 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 false,.aux 2 2 true]
private def right143 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok143 : backed 7 g143 label143 right143 = true := by decide +kernel
theorem sym128 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part128.done (Solved 7 T B) :=
  (Book.pair 136 (Book.pair 132 (Book.pair 130 (Book.pair 129 (by_marks (by decide) h ok128) (by_marks (by decide) h ok129)) (Book.pair 131 (by_marks (by decide) h ok130) (by_marks (by decide) h ok131))) (Book.pair 134 (Book.pair 133 (by_marks (by decide) h ok132) (by_marks (by decide) h ok133)) (Book.pair 135 (by_marks (by decide) h ok134) (by_marks (by decide) h ok135)))) (Book.pair 140 (Book.pair 138 (Book.pair 137 (by_marks (by decide) h ok136) (by_marks (by decide) h ok137)) (Book.pair 139 (by_marks (by decide) h ok138) (by_marks (by decide) h ok139))) (Book.pair 142 (Book.pair 141 (by_marks (by decide) h ok140) (by_marks (by decide) h ok141)) (Book.pair 143 (by_marks (by decide) h ok142) (by_marks (by decide) h ok143)))))
private def label144 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 2 false,.aux 2 0 true]
private def right144 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok144 : backed 7 g144 label144 right144 = true := by decide +kernel
private def label145 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 3 false,.aux 2 1 true]
private def right145 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok145 : backed 7 g145 label145 right145 = true := by decide +kernel
private def label146 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 1 false,.aux 2 3 true]
private def right146 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok146 : backed 7 g146 label146 right146 = true := by decide +kernel
private def label147 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 1 false,.aux 2 2 true]
private def right147 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok147 : backed 7 g147 label147 right147 = true := by decide +kernel
private def label148 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 2 false,.aux 2 1 true]
private def right148 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok148 : backed 7 g148 label148 right148 = true := by decide +kernel
private def label149 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 2 false,.aux 2 2 true]
private def right149 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok149 : backed 7 g149 label149 right149 = true := by decide +kernel
private def label150 : List Mark := [.root,.stem 2 1,.stem 2 3,.stem 2 0,.stem 2 2,.aux 2 0 false,.aux 2 3 true]
private def right150 : List Mark := [.root,.stem 2 1,.stem 2 3,.stem 2 0,.stem 2 2,.aux 2 0 true,.aux 2 0 false]
private theorem ok150 : backed 7 g150 label150 right150 = true := by decide +kernel
private def label151 : List Mark := [.root,.stem 2 1,.stem 2 3,.stem 2 0,.stem 2 2,.aux 2 3 false,.aux 2 0 true]
private def right151 : List Mark := [.root,.stem 2 1,.stem 2 3,.stem 2 0,.stem 2 2,.aux 2 0 true,.aux 2 0 false]
private theorem ok151 : backed 7 g151 label151 right151 = true := by decide +kernel
private def label152 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 1 false,.aux 2 1 true]
private def right152 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok152 : backed 7 g152 label152 right152 = true := by decide +kernel
private def label153 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 true]
private def right153 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok153 : backed 7 g153 label153 right153 = true := by decide +kernel
private def label154 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 1 true]
private def right154 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok154 : backed 7 g154 label154 right154 = true := by decide +kernel
private def label155 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 1 false,.aux 2 0 true]
private def right155 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok155 : backed 7 g155 label155 right155 = true := by decide +kernel
private def label156 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 1 0 false]
private def right156 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 1 0 true]
private theorem ok156 : backed 7 g156 label156 right156 = true := by decide +kernel
private def label157 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.aux 2 3 false,.aux 2 3 false]
private def right157 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.aux 2 0 true,.aux 2 0 false]
private theorem ok157 : backed 7 g157 label157 right157 = true := by decide +kernel
private def label158 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 2 false,.aux 2 2 false]
private def right158 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok158 : backed 7 g158 label158 right158 = true := by decide +kernel
private def label159 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 1 false,.aux 2 1 false]
private def right159 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok159 : backed 7 g159 label159 right159 = true := by decide +kernel
theorem sym144 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part144.done (Solved 7 T B) :=
  (Book.pair 152 (Book.pair 148 (Book.pair 146 (Book.pair 145 (by_marks (by decide) h ok144) (by_marks (by decide) h ok145)) (Book.pair 147 (by_marks (by decide) h ok146) (by_marks (by decide) h ok147))) (Book.pair 150 (Book.pair 149 (by_marks (by decide) h ok148) (by_marks (by decide) h ok149)) (Book.pair 151 (by_marks (by decide) h ok150) (by_marks (by decide) h ok151)))) (Book.pair 156 (Book.pair 154 (Book.pair 153 (by_marks (by decide) h ok152) (by_marks (by decide) h ok153)) (Book.pair 155 (by_marks (by decide) h ok154) (by_marks (by decide) h ok155))) (Book.pair 158 (Book.pair 157 (by_marks (by decide) h ok156) (by_marks (by decide) h ok157)) (Book.pair 159 (by_marks (by decide) h ok158) (by_marks (by decide) h ok159)))))
private def label160 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 false]
private def right160 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok160 : backed 7 g160 label160 right160 = true := by decide +kernel
private def label161 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 1,.stem 1 0,.stem 0 0]
private def right161 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 1,.stem 1 0,.stem 0 0]
private theorem ok161 : backed 7 g161 label161 right161 = true := by decide +kernel
private def label162 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 1,.stem 1 0,.aux 2 2 true]
private def right162 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 1,.stem 1 0,.aux 2 0 true]
private theorem ok162 : backed 7 g162 label162 right162 = true := by decide +kernel
private def label163 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 1,.stem 1 0,.aux 2 1 true]
private def right163 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 1,.stem 1 0,.aux 2 0 true]
private theorem ok163 : backed 7 g163 label163 right163 = true := by decide +kernel
private def label164 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true]
private def right164 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true]
private theorem ok164 : backed 7 g164 label164 right164 = true := by decide +kernel
private def label165 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 2 2 false,.stem 0 0]
private def right165 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 2 0 true,.stem 0 0]
private theorem ok165 : backed 7 g165 label165 right165 = true := by decide +kernel
private def label166 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.stem 0 0]
private def right166 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.stem 0 0]
private theorem ok166 : backed 7 g166 label166 right166 = true := by decide +kernel
private def label167 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 1 false,.stem 0 0]
private def right167 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true,.stem 0 0]
private theorem ok167 : backed 7 g167 label167 right167 = true := by decide +kernel
private def label168 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0]
private def right168 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0]
private theorem ok168 : backed 7 g168 label168 right168 = true := by decide +kernel
private def label169 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 2 2 true]
private def right169 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true]
private theorem ok169 : backed 7 g169 label169 right169 = true := by decide +kernel
private def label170 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 2 2 false,.aux 2 2 true]
private def right170 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok170 : backed 7 g170 label170 right170 = true := by decide +kernel
private def label171 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 false,.aux 2 2 true]
private def right171 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok171 : backed 7 g171 label171 right171 = true := by decide +kernel
private def label172 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 2 1 true]
private def right172 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true]
private theorem ok172 : backed 7 g172 label172 right172 = true := by decide +kernel
private def label173 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 2 false,.aux 2 0 true]
private def right173 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok173 : backed 7 g173 label173 right173 = true := by decide +kernel
private def label174 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 2 false,.aux 2 1 true]
private def right174 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok174 : backed 7 g174 label174 right174 = true := by decide +kernel
private def label175 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 1 false,.aux 2 2 true]
private def right175 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok175 : backed 7 g175 label175 right175 = true := by decide +kernel
theorem sym160 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part160.done (Solved 7 T B) :=
  (Book.pair 168 (Book.pair 164 (Book.pair 162 (Book.pair 161 (by_marks (by decide) h ok160) (by_marks (by decide) h ok161)) (Book.pair 163 (by_marks (by decide) h ok162) (by_marks (by decide) h ok163))) (Book.pair 166 (Book.pair 165 (by_marks (by decide) h ok164) (by_marks (by decide) h ok165)) (Book.pair 167 (by_marks (by decide) h ok166) (by_marks (by decide) h ok167)))) (Book.pair 172 (Book.pair 170 (Book.pair 169 (by_marks (by decide) h ok168) (by_marks (by decide) h ok169)) (Book.pair 171 (by_marks (by decide) h ok170) (by_marks (by decide) h ok171))) (Book.pair 174 (Book.pair 173 (by_marks (by decide) h ok172) (by_marks (by decide) h ok173)) (Book.pair 175 (by_marks (by decide) h ok174) (by_marks (by decide) h ok175)))))
private def label176 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 1 false,.aux 2 1 true]
private def right176 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok176 : backed 7 g176 label176 right176 = true := by decide +kernel
private def label177 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 true]
private def right177 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok177 : backed 7 g177 label177 right177 = true := by decide +kernel
private def label178 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true]
private def right178 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true]
private theorem ok178 : backed 7 g178 label178 right178 = true := by decide +kernel
private def label179 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 1 true]
private def right179 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok179 : backed 7 g179 label179 right179 = true := by decide +kernel
private def label180 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 false,.aux 2 0 true]
private def right180 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok180 : backed 7 g180 label180 right180 = true := by decide +kernel
private def label181 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 2,.aux 2 2 false,.aux 2 2 false,.stem 0 0]
private def right181 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 2,.aux 2 0 true,.aux 2 0 false,.stem 0 0]
private theorem ok181 : backed 7 g181 label181 right181 = true := by decide +kernel
private def label182 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 2 false,.aux 2 2 false,.stem 0 0]
private def right182 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.aux 2 0 false,.stem 0 0]
private theorem ok182 : backed 7 g182 label182 right182 = true := by decide +kernel
private def label183 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 false,.aux 2 2 false,.stem 0 0]
private def right183 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true,.aux 2 0 false,.stem 0 0]
private theorem ok183 : backed 7 g183 label183 right183 = true := by decide +kernel
private def label184 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 2 false,.aux 2 1 false,.stem 0 0]
private def right184 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true,.aux 2 0 false,.stem 0 0]
private theorem ok184 : backed 7 g184 label184 right184 = true := by decide +kernel
private def label185 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 1 false,.aux 2 1 false,.stem 0 0]
private def right185 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true,.aux 2 0 false,.stem 0 0]
private theorem ok185 : backed 7 g185 label185 right185 = true := by decide +kernel
private def label186 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0]
private def right186 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0]
private theorem ok186 : backed 7 g186 label186 right186 = true := by decide +kernel
private def label187 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 1 false,.stem 0 0]
private def right187 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0]
private theorem ok187 : backed 7 g187 label187 right187 = true := by decide +kernel
private def label188 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0]
private def right188 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0]
private theorem ok188 : backed 7 g188 label188 right188 = true := by decide +kernel
private def label189 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 1 false,.aux 2 1 false,.stem 0 0]
private def right189 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0]
private theorem ok189 : backed 7 g189 label189 right189 = true := by decide +kernel
private def label190 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 1,.stem 1 0,.aux 1 0 false]
private def right190 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 1,.stem 1 0,.aux 1 0 true]
private theorem ok190 : backed 7 g190 label190 right190 = true := by decide +kernel
private def label191 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 1,.stem 1 0,.aux 1 1 false]
private def right191 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 1,.stem 1 0,.aux 1 0 true]
private theorem ok191 : backed 7 g191 label191 right191 = true := by decide +kernel
theorem sym176 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part176.done (Solved 7 T B) :=
  (Book.pair 184 (Book.pair 180 (Book.pair 178 (Book.pair 177 (by_marks (by decide) h ok176) (by_marks (by decide) h ok177)) (Book.pair 179 (by_marks (by decide) h ok178) (by_marks (by decide) h ok179))) (Book.pair 182 (Book.pair 181 (by_marks (by decide) h ok180) (by_marks (by decide) h ok181)) (Book.pair 183 (by_marks (by decide) h ok182) (by_marks (by decide) h ok183)))) (Book.pair 188 (Book.pair 186 (Book.pair 185 (by_marks (by decide) h ok184) (by_marks (by decide) h ok185)) (Book.pair 187 (by_marks (by decide) h ok186) (by_marks (by decide) h ok187))) (Book.pair 190 (Book.pair 189 (by_marks (by decide) h ok188) (by_marks (by decide) h ok189)) (Book.pair 191 (by_marks (by decide) h ok190) (by_marks (by decide) h ok191)))))

end MelissenBridge.Graphs.C7
