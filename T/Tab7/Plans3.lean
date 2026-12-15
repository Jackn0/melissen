import T.Bills
import T.Tab7.Book

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C7
open Malfatti Coding Coding.Tab7
open MelissenBridge.Model MelissenBridge.Further
private def label576 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private def right576 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok576 : backed 7 g576 label576 right576 = true := by decide +kernel
private def label577 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 1 0 false]
private def right577 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0,.aux 1 0 true]
private theorem ok577 : backed 7 g577 label577 right577 = true := by decide +kernel
private def label578 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private def right578 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok578 : backed 7 g578 label578 right578 = true := by decide +kernel
private def label579 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private def right579 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok579 : backed 7 g579 label579 right579 = true := by decide +kernel
private def label580 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 1 0 false]
private def right580 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0,.aux 1 0 true]
private theorem ok580 : backed 7 g580 label580 right580 = true := by decide +kernel
private def label581 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private def right581 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok581 : backed 7 g581 label581 right581 = true := by decide +kernel
private def label582 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private def right582 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok582 : backed 7 g582 label582 right582 = true := by decide +kernel
private def label583 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.stem 0 0,.aux 1 0 true]
private def right583 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok583 : backed 7 g583 label583 right583 = true := by decide +kernel
private def label584 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 false,.stem 0 0,.aux 2 0 false]
private def right584 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok584 : backed 7 g584 label584 right584 = true := by decide +kernel
private def label585 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 1,.stem 1 2,.aux 1 2 false,.aux 1 2 false]
private def right585 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 1,.stem 1 2,.aux 1 0 true,.aux 1 0 false]
private theorem ok585 : backed 7 g585 label585 right585 = true := by decide +kernel
private def label586 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 false,.aux 1 2 false]
private def right586 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok586 : backed 7 g586 label586 right586 = true := by decide +kernel
private def label587 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 false,.aux 1 2 false]
private def right587 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok587 : backed 7 g587 label587 right587 = true := by decide +kernel
private def label588 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 2 false,.aux 1 1 false]
private def right588 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok588 : backed 7 g588 label588 right588 = true := by decide +kernel
private def label589 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 false,.aux 1 1 false]
private def right589 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok589 : backed 7 g589 label589 right589 = true := by decide +kernel
private def label590 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]
private def right590 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok590 : backed 7 g590 label590 right590 = true := by decide +kernel
private def label591 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 1 false]
private def right591 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok591 : backed 7 g591 label591 right591 = true := by decide +kernel
theorem sym576 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part576.done (Solved 7 T B) :=
  (Book.pair 584 (Book.pair 580 (Book.pair 578 (Book.pair 577 (by_marks (by decide) h ok576) (by_marks (by decide) h ok577)) (Book.pair 579 (by_marks (by decide) h ok578) (by_marks (by decide) h ok579))) (Book.pair 582 (Book.pair 581 (by_marks (by decide) h ok580) (by_marks (by decide) h ok581)) (Book.pair 583 (by_marks (by decide) h ok582) (by_marks (by decide) h ok583)))) (Book.pair 588 (Book.pair 586 (Book.pair 585 (by_marks (by decide) h ok584) (by_marks (by decide) h ok585)) (Book.pair 587 (by_marks (by decide) h ok586) (by_marks (by decide) h ok587))) (Book.pair 590 (Book.pair 589 (by_marks (by decide) h ok588) (by_marks (by decide) h ok589)) (Book.pair 591 (by_marks (by decide) h ok590) (by_marks (by decide) h ok591)))))
private def label592 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]
private def right592 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok592 : backed 7 g592 label592 right592 = true := by decide +kernel
private def label593 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 1 false,.aux 1 1 false]
private def right593 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok593 : backed 7 g593 label593 right593 = true := by decide +kernel
private def label594 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 false,.aux 1 2 false]
private def right594 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok594 : backed 7 g594 label594 right594 = true := by decide +kernel
private def label595 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 false,.aux 1 1 false]
private def right595 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok595 : backed 7 g595 label595 right595 = true := by decide +kernel
private def label596 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]
private def right596 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok596 : backed 7 g596 label596 right596 = true := by decide +kernel
private def label597 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 1,.aux 2 0 false,.aux 1 1 false,.aux 1 1 false]
private def right597 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 1,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok597 : backed 7 g597 label597 right597 = true := by decide +kernel
private def label598 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 0 false,.aux 1 0 false]
private def right598 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok598 : backed 7 g598 label598 right598 = true := by decide +kernel
private def label599 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 0 false,.aux 1 1 false]
private def right599 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok599 : backed 7 g599 label599 right599 = true := by decide +kernel
private def label600 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 0 false,.aux 1 0 false]
private def right600 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok600 : backed 7 g600 label600 right600 = true := by decide +kernel
private def label601 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 1 false,.aux 1 1 false]
private def right601 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok601 : backed 7 g601 label601 right601 = true := by decide +kernel
private def label602 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 0 false,.aux 2 0 false]
private def right602 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 2 0 false]
private theorem ok602 : backed 7 g602 label602 right602 = true := by decide +kernel
private def label603 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 0 false,.aux 1 0 false]
private def right603 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok603 : backed 7 g603 label603 right603 = true := by decide +kernel
private def label604 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 1 false,.aux 2 0 false]
private def right604 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 2 0 false]
private theorem ok604 : backed 7 g604 label604 right604 = true := by decide +kernel
private def label605 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 1 false,.aux 1 1 false]
private def right605 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok605 : backed 7 g605 label605 right605 = true := by decide +kernel
private def label606 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 1,.stem 0 0]
private def right606 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 1,.stem 0 0]
private theorem ok606 : backed 7 g606 label606 right606 = true := by decide +kernel
private def label607 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 0,.aux 0 0 false]
private def right607 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 0,.aux 0 0 true]
private theorem ok607 : backed 7 g607 label607 right607 = true := by decide +kernel
theorem sym592 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part592.done (Solved 7 T B) :=
  (Book.pair 600 (Book.pair 596 (Book.pair 594 (Book.pair 593 (by_marks (by decide) h ok592) (by_marks (by decide) h ok593)) (Book.pair 595 (by_marks (by decide) h ok594) (by_marks (by decide) h ok595))) (Book.pair 598 (Book.pair 597 (by_marks (by decide) h ok596) (by_marks (by decide) h ok597)) (Book.pair 599 (by_marks (by decide) h ok598) (by_marks (by decide) h ok599)))) (Book.pair 604 (Book.pair 602 (Book.pair 601 (by_marks (by decide) h ok600) (by_marks (by decide) h ok601)) (Book.pair 603 (by_marks (by decide) h ok602) (by_marks (by decide) h ok603))) (Book.pair 606 (Book.pair 605 (by_marks (by decide) h ok604) (by_marks (by decide) h ok605)) (Book.pair 607 (by_marks (by decide) h ok606) (by_marks (by decide) h ok607)))))
private def label608 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true,.stem 0 1,.stem 0 0]
private def right608 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.stem 0 1,.stem 0 0]
private theorem ok608 : backed 7 g608 label608 right608 = true := by decide +kernel
private def label609 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true,.stem 0 1,.stem 0 0]
private def right609 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.stem 0 1,.stem 0 0]
private theorem ok609 : backed 7 g609 label609 right609 = true := by decide +kernel
private def label610 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0]
private def right610 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0]
private theorem ok610 : backed 7 g610 label610 right610 = true := by decide +kernel
private def label611 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true,.stem 0 0,.aux 0 0 false]
private def right611 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok611 : backed 7 g611 label611 right611 = true := by decide +kernel
private def label612 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true,.stem 0 0,.aux 0 0 false]
private def right612 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok612 : backed 7 g612 label612 right612 = true := by decide +kernel
private def label613 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false]
private def right613 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok613 : backed 7 g613 label613 right613 = true := by decide +kernel
private def label614 : List Mark := [.root,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 true,.stem 0 1,.stem 0 0]
private def right614 : List Mark := [.root,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false,.stem 0 1,.stem 0 0]
private theorem ok614 : backed 7 g614 label614 right614 = true := by decide +kernel
private def label615 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 1,.stem 0 0]
private def right615 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 1,.stem 0 0]
private theorem ok615 : backed 7 g615 label615 right615 = true := by decide +kernel
private def label616 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 true,.stem 0 1,.stem 0 0]
private def right616 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 1,.stem 0 0]
private theorem ok616 : backed 7 g616 label616 right616 = true := by decide +kernel
private def label617 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 1,.stem 0 0]
private def right617 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 1,.stem 0 0]
private theorem ok617 : backed 7 g617 label617 right617 = true := by decide +kernel
private def label618 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true,.stem 0 1,.stem 0 0]
private def right618 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 1,.stem 0 0]
private theorem ok618 : backed 7 g618 label618 right618 = true := by decide +kernel
private def label619 : List Mark := [.root,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 true,.stem 0 0,.aux 0 0 false]
private def right619 : List Mark := [.root,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok619 : backed 7 g619 label619 right619 = true := by decide +kernel
private def label620 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 0 0 false]
private def right620 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok620 : backed 7 g620 label620 right620 = true := by decide +kernel
private def label621 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 true,.stem 0 0,.aux 0 0 false]
private def right621 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok621 : backed 7 g621 label621 right621 = true := by decide +kernel
private def label622 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 0 0 false]
private def right622 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok622 : backed 7 g622 label622 right622 = true := by decide +kernel
private def label623 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true,.stem 0 0,.aux 0 0 false]
private def right623 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok623 : backed 7 g623 label623 right623 = true := by decide +kernel
theorem sym608 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part608.done (Solved 7 T B) :=
  (Book.pair 616 (Book.pair 612 (Book.pair 610 (Book.pair 609 (by_marks (by decide) h ok608) (by_marks (by decide) h ok609)) (Book.pair 611 (by_marks (by decide) h ok610) (by_marks (by decide) h ok611))) (Book.pair 614 (Book.pair 613 (by_marks (by decide) h ok612) (by_marks (by decide) h ok613)) (Book.pair 615 (by_marks (by decide) h ok614) (by_marks (by decide) h ok615)))) (Book.pair 620 (Book.pair 618 (Book.pair 617 (by_marks (by decide) h ok616) (by_marks (by decide) h ok617)) (Book.pair 619 (by_marks (by decide) h ok618) (by_marks (by decide) h ok619))) (Book.pair 622 (Book.pair 621 (by_marks (by decide) h ok620) (by_marks (by decide) h ok621)) (Book.pair 623 (by_marks (by decide) h ok622) (by_marks (by decide) h ok623)))))
private def label624 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.stem 0 0,.aux 1 3 false]
private def right624 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.stem 0 0,.aux 1 0 true]
private theorem ok624 : backed 7 g624 label624 right624 = true := by decide +kernel
private def label625 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 0,.aux 0 0 true]
private def right625 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 0,.aux 0 0 true]
private theorem ok625 : backed 7 g625 label625 right625 = true := by decide +kernel
private def label626 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 0,.aux 1 2 false]
private def right626 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 0,.aux 1 0 true]
private theorem ok626 : backed 7 g626 label626 right626 = true := by decide +kernel
private def label627 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 1 1 false]
private def right627 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 1 0 true]
private theorem ok627 : backed 7 g627 label627 right627 = true := by decide +kernel
private def label628 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false]
private def right628 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true]
private theorem ok628 : backed 7 g628 label628 right628 = true := by decide +kernel
private def label629 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true,.stem 0 0,.aux 0 0 true]
private def right629 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok629 : backed 7 g629 label629 right629 = true := by decide +kernel
private def label630 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true,.stem 0 0,.aux 1 2 false]
private def right630 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok630 : backed 7 g630 label630 right630 = true := by decide +kernel
private def label631 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.stem 0 0,.aux 1 2 false]
private def right631 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok631 : backed 7 g631 label631 right631 = true := by decide +kernel
private def label632 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 2 true,.stem 0 0,.aux 1 0 false]
private def right632 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok632 : backed 7 g632 label632 right632 = true := by decide +kernel
private def label633 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true,.stem 0 0,.aux 0 0 true]
private def right633 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok633 : backed 7 g633 label633 right633 = true := by decide +kernel
private def label634 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 2 true,.stem 0 0,.aux 1 1 false]
private def right634 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok634 : backed 7 g634 label634 right634 = true := by decide +kernel
private def label635 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true,.stem 0 0,.aux 1 2 false]
private def right635 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok635 : backed 7 g635 label635 right635 = true := by decide +kernel
private def label636 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true,.stem 0 0,.aux 1 1 false]
private def right636 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok636 : backed 7 g636 label636 right636 = true := by decide +kernel
private def label637 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private def right637 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok637 : backed 7 g637 label637 right637 = true := by decide +kernel
private def label638 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private def right638 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok638 : backed 7 g638 label638 right638 = true := by decide +kernel
private def label639 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 1 false]
private def right639 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok639 : backed 7 g639 label639 right639 = true := by decide +kernel
theorem sym624 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part624.done (Solved 7 T B) :=
  (Book.pair 632 (Book.pair 628 (Book.pair 626 (Book.pair 625 (by_marks (by decide) h ok624) (by_marks (by decide) h ok625)) (Book.pair 627 (by_marks (by decide) h ok626) (by_marks (by decide) h ok627))) (Book.pair 630 (Book.pair 629 (by_marks (by decide) h ok628) (by_marks (by decide) h ok629)) (Book.pair 631 (by_marks (by decide) h ok630) (by_marks (by decide) h ok631)))) (Book.pair 636 (Book.pair 634 (Book.pair 633 (by_marks (by decide) h ok632) (by_marks (by decide) h ok633)) (Book.pair 635 (by_marks (by decide) h ok634) (by_marks (by decide) h ok635))) (Book.pair 638 (Book.pair 637 (by_marks (by decide) h ok636) (by_marks (by decide) h ok637)) (Book.pair 639 (by_marks (by decide) h ok638) (by_marks (by decide) h ok639)))))
private def label640 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 1 0 false]
private def right640 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok640 : backed 7 g640 label640 right640 = true := by decide +kernel
private def label641 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true,.stem 0 0,.aux 1 2 true]
private def right641 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok641 : backed 7 g641 label641 right641 = true := by decide +kernel
private def label642 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true,.stem 0 0,.aux 1 1 true]
private def right642 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok642 : backed 7 g642 label642 right642 = true := by decide +kernel
private def label643 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 true]
private def right643 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok643 : backed 7 g643 label643 right643 = true := by decide +kernel
private def label644 : List Mark := [.root,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 true,.stem 0 0,.aux 0 0 true]
private def right644 : List Mark := [.root,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok644 : backed 7 g644 label644 right644 = true := by decide +kernel
private def label645 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private def right645 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok645 : backed 7 g645 label645 right645 = true := by decide +kernel
private def label646 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 true,.stem 0 0,.aux 0 0 true]
private def right646 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok646 : backed 7 g646 label646 right646 = true := by decide +kernel
private def label647 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private def right647 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok647 : backed 7 g647 label647 right647 = true := by decide +kernel
private def label648 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true,.stem 0 0,.aux 0 0 true]
private def right648 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok648 : backed 7 g648 label648 right648 = true := by decide +kernel
private def label649 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 2,.stem 1 3,.aux 1 3 false,.aux 1 3 false]
private def right649 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 2,.stem 1 3,.aux 1 0 true,.aux 1 0 false]
private theorem ok649 : backed 7 g649 label649 right649 = true := by decide +kernel
private def label650 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 3 false,.aux 1 3 false]
private def right650 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 0 true,.aux 1 0 false]
private theorem ok650 : backed 7 g650 label650 right650 = true := by decide +kernel
private def label651 : List Mark := [.root,.stem 1 0,.stem 1 3,.stem 1 1,.stem 1 2,.aux 1 3 false,.aux 1 2 false]
private def right651 : List Mark := [.root,.stem 1 0,.stem 1 3,.stem 1 1,.stem 1 2,.aux 1 0 true,.aux 1 0 false]
private theorem ok651 : backed 7 g651 label651 right651 = true := by decide +kernel
private def label652 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 false,.aux 1 2 false]
private def right652 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok652 : backed 7 g652 label652 right652 = true := by decide +kernel
private def label653 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 3 false,.aux 1 1 false]
private def right653 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok653 : backed 7 g653 label653 right653 = true := by decide +kernel
private def label654 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 1 false,.aux 1 2 false]
private def right654 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok654 : backed 7 g654 label654 right654 = true := by decide +kernel
private def label655 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 false,.aux 1 2 false]
private def right655 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok655 : backed 7 g655 label655 right655 = true := by decide +kernel
theorem sym640 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part640.done (Solved 7 T B) :=
  (Book.pair 648 (Book.pair 644 (Book.pair 642 (Book.pair 641 (by_marks (by decide) h ok640) (by_marks (by decide) h ok641)) (Book.pair 643 (by_marks (by decide) h ok642) (by_marks (by decide) h ok643))) (Book.pair 646 (Book.pair 645 (by_marks (by decide) h ok644) (by_marks (by decide) h ok645)) (Book.pair 647 (by_marks (by decide) h ok646) (by_marks (by decide) h ok647)))) (Book.pair 652 (Book.pair 650 (Book.pair 649 (by_marks (by decide) h ok648) (by_marks (by decide) h ok649)) (Book.pair 651 (by_marks (by decide) h ok650) (by_marks (by decide) h ok651))) (Book.pair 654 (Book.pair 653 (by_marks (by decide) h ok652) (by_marks (by decide) h ok653)) (Book.pair 655 (by_marks (by decide) h ok654) (by_marks (by decide) h ok655)))))
private def label656 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 1,.stem 1 2,.aux 1 2 false,.aux 1 2 false]
private def right656 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 1,.stem 1 2,.aux 1 0 true,.aux 1 0 false]
private theorem ok656 : backed 7 g656 label656 right656 = true := by decide +kernel
private def label657 : List Mark := [.root,.stem 1 1,.stem 1 3,.stem 1 0,.stem 1 2,.aux 1 0 false,.aux 1 3 false]
private def right657 : List Mark := [.root,.stem 1 1,.stem 1 3,.stem 1 0,.stem 1 2,.aux 1 0 true,.aux 1 0 false]
private theorem ok657 : backed 7 g657 label657 right657 = true := by decide +kernel
private def label658 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 false,.aux 1 1 false]
private def right658 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok658 : backed 7 g658 label658 right658 = true := by decide +kernel
private def label659 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]
private def right659 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok659 : backed 7 g659 label659 right659 = true := by decide +kernel
private def label660 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 1 false]
private def right660 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok660 : backed 7 g660 label660 right660 = true := by decide +kernel
private def label661 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]
private def right661 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok661 : backed 7 g661 label661 right661 = true := by decide +kernel
private def label662 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 1 false,.aux 1 1 false]
private def right662 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok662 : backed 7 g662 label662 right662 = true := by decide +kernel
private def label663 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 3 false,.aux 1 3 false]
private def right663 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 0 true,.aux 1 0 false]
private theorem ok663 : backed 7 g663 label663 right663 = true := by decide +kernel
private def label664 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 false,.aux 1 2 false]
private def right664 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok664 : backed 7 g664 label664 right664 = true := by decide +kernel
private def label665 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 false,.aux 1 1 false]
private def right665 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok665 : backed 7 g665 label665 right665 = true := by decide +kernel
private def label666 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]
private def right666 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok666 : backed 7 g666 label666 right666 = true := by decide +kernel
private def label667 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 2,.stem 0 0,.stem 0 1]
private def right667 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 2,.stem 0 0,.stem 0 1]
private theorem ok667 : backed 7 g667 label667 right667 = true := by decide +kernel
private def label668 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 0 1,.stem 0 0,.aux 2 2 true]
private def right668 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 0 1,.stem 0 0,.aux 2 0 true]
private theorem ok668 : backed 7 g668 label668 right668 = true := by decide +kernel
private def label669 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right669 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok669 : backed 7 g669 label669 right669 = true := by decide +kernel
private def label670 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 1,.stem 0 0,.aux 2 1 true]
private def right670 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 1,.stem 0 0,.aux 2 0 true]
private theorem ok670 : backed 7 g670 label670 right670 = true := by decide +kernel
private def label671 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 1,.stem 0 0,.aux 0 1 false]
private def right671 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok671 : backed 7 g671 label671 right671 = true := by decide +kernel
theorem sym656 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part656.done (Solved 7 T B) :=
  (Book.pair 664 (Book.pair 660 (Book.pair 658 (Book.pair 657 (by_marks (by decide) h ok656) (by_marks (by decide) h ok657)) (Book.pair 659 (by_marks (by decide) h ok658) (by_marks (by decide) h ok659))) (Book.pair 662 (Book.pair 661 (by_marks (by decide) h ok660) (by_marks (by decide) h ok661)) (Book.pair 663 (by_marks (by decide) h ok662) (by_marks (by decide) h ok663)))) (Book.pair 668 (Book.pair 666 (Book.pair 665 (by_marks (by decide) h ok664) (by_marks (by decide) h ok665)) (Book.pair 667 (by_marks (by decide) h ok666) (by_marks (by decide) h ok667))) (Book.pair 670 (Book.pair 669 (by_marks (by decide) h ok668) (by_marks (by decide) h ok669)) (Book.pair 671 (by_marks (by decide) h ok670) (by_marks (by decide) h ok671)))))
private def label672 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true]
private def right672 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true]
private theorem ok672 : backed 7 g672 label672 right672 = true := by decide +kernel
private def label673 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 0 0,.aux 0 0 false,.aux 2 2 true]
private def right673 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 0 0,.aux 0 0 true,.aux 2 0 true]
private theorem ok673 : backed 7 g673 label673 right673 = true := by decide +kernel
private def label674 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 2,.stem 0 0,.aux 2 2 true,.aux 2 2 true]
private def right674 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 2,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok674 : backed 7 g674 label674 right674 = true := by decide +kernel
private def label675 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 0 0,.aux 2 2 true,.aux 2 2 true]
private def right675 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok675 : backed 7 g675 label675 right675 = true := by decide +kernel
private def label676 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right676 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok676 : backed 7 g676 label676 right676 = true := by decide +kernel
private def label677 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 2 0 true,.aux 2 2 true]
private def right677 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok677 : backed 7 g677 label677 right677 = true := by decide +kernel
private def label678 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 0 0 false,.aux 2 1 true]
private def right678 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 0 0 true,.aux 2 0 true]
private theorem ok678 : backed 7 g678 label678 right678 = true := by decide +kernel
private def label679 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right679 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok679 : backed 7 g679 label679 right679 = true := by decide +kernel
private def label680 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 2 2 true,.aux 2 1 true]
private def right680 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok680 : backed 7 g680 label680 right680 = true := by decide +kernel
private def label681 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 2 1 true,.aux 2 1 true]
private def right681 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok681 : backed 7 g681 label681 right681 = true := by decide +kernel
private def label682 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 false]
private def right682 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok682 : backed 7 g682 label682 right682 = true := by decide +kernel
private def label683 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true]
private def right683 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok683 : backed 7 g683 label683 right683 = true := by decide +kernel
private def label684 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 1 true]
private def right684 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok684 : backed 7 g684 label684 right684 = true := by decide +kernel
private def label685 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true]
private def right685 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok685 : backed 7 g685 label685 right685 = true := by decide +kernel
private def label686 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 1 true,.aux 2 1 true]
private def right686 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok686 : backed 7 g686 label686 right686 = true := by decide +kernel
private def label687 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right687 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok687 : backed 7 g687 label687 right687 = true := by decide +kernel
theorem sym672 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part672.done (Solved 7 T B) :=
  (Book.pair 680 (Book.pair 676 (Book.pair 674 (Book.pair 673 (by_marks (by decide) h ok672) (by_marks (by decide) h ok673)) (Book.pair 675 (by_marks (by decide) h ok674) (by_marks (by decide) h ok675))) (Book.pair 678 (Book.pair 677 (by_marks (by decide) h ok676) (by_marks (by decide) h ok677)) (Book.pair 679 (by_marks (by decide) h ok678) (by_marks (by decide) h ok679)))) (Book.pair 684 (Book.pair 682 (Book.pair 681 (by_marks (by decide) h ok680) (by_marks (by decide) h ok681)) (Book.pair 683 (by_marks (by decide) h ok682) (by_marks (by decide) h ok683))) (Book.pair 686 (Book.pair 685 (by_marks (by decide) h ok684) (by_marks (by decide) h ok685)) (Book.pair 687 (by_marks (by decide) h ok686) (by_marks (by decide) h ok687)))))
private def label688 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 1,.stem 0 0,.aux 0 1 true]
private def right688 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok688 : backed 7 g688 label688 right688 = true := by decide +kernel
private def label689 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 0 0,.aux 2 2 true,.aux 0 0 true]
private def right689 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok689 : backed 7 g689 label689 right689 = true := by decide +kernel
private def label690 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 0 0 false,.aux 0 0 true]
private def right690 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok690 : backed 7 g690 label690 right690 = true := by decide +kernel
private def label691 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 2 1 true,.aux 0 0 true]
private def right691 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok691 : backed 7 g691 label691 right691 = true := by decide +kernel
private def label692 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private def right692 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok692 : backed 7 g692 label692 right692 = true := by decide +kernel
private def label693 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 0 0,.aux 2 2 true,.aux 2 2 true]
private def right693 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok693 : backed 7 g693 label693 right693 = true := by decide +kernel
private def label694 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right694 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok694 : backed 7 g694 label694 right694 = true := by decide +kernel
private def label695 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 2 1 true,.aux 2 1 true]
private def right695 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok695 : backed 7 g695 label695 right695 = true := by decide +kernel
private def label696 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true]
private def right696 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok696 : backed 7 g696 label696 right696 = true := by decide +kernel
private def label697 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right697 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok697 : backed 7 g697 label697 right697 = true := by decide +kernel
private def label698 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right698 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok698 : backed 7 g698 label698 right698 = true := by decide +kernel
private def label699 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right699 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok699 : backed 7 g699 label699 right699 = true := by decide +kernel
private def label700 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1]
private def right700 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1]
private theorem ok700 : backed 7 g700 label700 right700 = true := by decide +kernel
private def label701 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true]
private def right701 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true]
private theorem ok701 : backed 7 g701 label701 right701 = true := by decide +kernel
private def label702 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right702 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok702 : backed 7 g702 label702 right702 = true := by decide +kernel
private def label703 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 1 true]
private def right703 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true]
private theorem ok703 : backed 7 g703 label703 right703 = true := by decide +kernel
theorem sym688 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part688.done (Solved 7 T B) :=
  (Book.pair 696 (Book.pair 692 (Book.pair 690 (Book.pair 689 (by_marks (by decide) h ok688) (by_marks (by decide) h ok689)) (Book.pair 691 (by_marks (by decide) h ok690) (by_marks (by decide) h ok691))) (Book.pair 694 (Book.pair 693 (by_marks (by decide) h ok692) (by_marks (by decide) h ok693)) (Book.pair 695 (by_marks (by decide) h ok694) (by_marks (by decide) h ok695)))) (Book.pair 700 (Book.pair 698 (Book.pair 697 (by_marks (by decide) h ok696) (by_marks (by decide) h ok697)) (Book.pair 699 (by_marks (by decide) h ok698) (by_marks (by decide) h ok699))) (Book.pair 702 (Book.pair 701 (by_marks (by decide) h ok700) (by_marks (by decide) h ok701)) (Book.pair 703 (by_marks (by decide) h ok702) (by_marks (by decide) h ok703)))))
private def label704 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false]
private def right704 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok704 : backed 7 g704 label704 right704 = true := by decide +kernel
private def label705 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 1 0,.stem 0 0,.aux 2 1 true,.aux 2 1 true]
private def right705 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok705 : backed 7 g705 label705 right705 = true := by decide +kernel
private def label706 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 false]
private def right706 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok706 : backed 7 g706 label706 right706 = true := by decide +kernel
private def label707 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true]
private def right707 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok707 : backed 7 g707 label707 right707 = true := by decide +kernel
private def label708 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right708 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok708 : backed 7 g708 label708 right708 = true := by decide +kernel
private def label709 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 1 true]
private def right709 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok709 : backed 7 g709 label709 right709 = true := by decide +kernel
private def label710 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 2 1 true]
private def right710 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 2 0 true]
private theorem ok710 : backed 7 g710 label710 right710 = true := by decide +kernel
private def label711 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true]
private def right711 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok711 : backed 7 g711 label711 right711 = true := by decide +kernel
private def label712 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right712 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok712 : backed 7 g712 label712 right712 = true := by decide +kernel
private def label713 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 1 true,.aux 2 1 true]
private def right713 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok713 : backed 7 g713 label713 right713 = true := by decide +kernel
private def label714 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 2,.stem 0 0,.stem 0 1]
private def right714 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 2,.stem 0 0,.stem 0 1]
private theorem ok714 : backed 7 g714 label714 right714 = true := by decide +kernel
private def label715 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 2,.stem 0 0,.stem 0 1]
private def right715 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 2,.stem 0 0,.stem 0 1]
private theorem ok715 : backed 7 g715 label715 right715 = true := by decide +kernel
private def label716 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 2 0 true]
private def right716 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 2 0 false]
private theorem ok716 : backed 7 g716 label716 right716 = true := by decide +kernel
private def label717 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right717 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok717 : backed 7 g717 label717 right717 = true := by decide +kernel
private def label718 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 2 1 true]
private def right718 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 2 0 false]
private theorem ok718 : backed 7 g718 label718 right718 = true := by decide +kernel
private def label719 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 1 false]
private def right719 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok719 : backed 7 g719 label719 right719 = true := by decide +kernel
theorem sym704 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part704.done (Solved 7 T B) :=
  (Book.pair 712 (Book.pair 708 (Book.pair 706 (Book.pair 705 (by_marks (by decide) h ok704) (by_marks (by decide) h ok705)) (Book.pair 707 (by_marks (by decide) h ok706) (by_marks (by decide) h ok707))) (Book.pair 710 (Book.pair 709 (by_marks (by decide) h ok708) (by_marks (by decide) h ok709)) (Book.pair 711 (by_marks (by decide) h ok710) (by_marks (by decide) h ok711)))) (Book.pair 716 (Book.pair 714 (Book.pair 713 (by_marks (by decide) h ok712) (by_marks (by decide) h ok713)) (Book.pair 715 (by_marks (by decide) h ok714) (by_marks (by decide) h ok715))) (Book.pair 718 (Book.pair 717 (by_marks (by decide) h ok716) (by_marks (by decide) h ok717)) (Book.pair 719 (by_marks (by decide) h ok718) (by_marks (by decide) h ok719)))))
private def label720 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 1,.stem 0 0,.aux 2 0 true]
private def right720 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 2 0 false]
private theorem ok720 : backed 7 g720 label720 right720 = true := by decide +kernel
private def label721 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right721 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok721 : backed 7 g721 label721 right721 = true := by decide +kernel
private def label722 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 1,.stem 0 0,.aux 2 1 true]
private def right722 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 2 0 false]
private theorem ok722 : backed 7 g722 label722 right722 = true := by decide +kernel
private def label723 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 1,.stem 0 0,.aux 0 1 false]
private def right723 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok723 : backed 7 g723 label723 right723 = true := by decide +kernel
private def label724 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 2 0 true,.aux 0 0 false]
private def right724 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false,.aux 0 0 true]
private theorem ok724 : backed 7 g724 label724 right724 = true := by decide +kernel
private def label725 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right725 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok725 : backed 7 g725 label725 right725 = true := by decide +kernel
private def label726 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false,.aux 2 1 true]
private def right726 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 2 0 false]
private theorem ok726 : backed 7 g726 label726 right726 = true := by decide +kernel
private def label727 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right727 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok727 : backed 7 g727 label727 right727 = true := by decide +kernel
private def label728 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 0,.aux 2 0 true,.aux 0 0 false]
private def right728 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false,.aux 0 0 true]
private theorem ok728 : backed 7 g728 label728 right728 = true := by decide +kernel
private def label729 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right729 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok729 : backed 7 g729 label729 right729 = true := by decide +kernel
private def label730 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 0,.aux 0 0 false,.aux 2 1 true]
private def right730 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 2 0 false]
private theorem ok730 : backed 7 g730 label730 right730 = true := by decide +kernel
private def label731 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right731 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok731 : backed 7 g731 label731 right731 = true := by decide +kernel
private def label732 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false]
private def right732 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true]
private theorem ok732 : backed 7 g732 label732 right732 = true := by decide +kernel
private def label733 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right733 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok733 : backed 7 g733 label733 right733 = true := by decide +kernel
private def label734 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 true]
private def right734 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok734 : backed 7 g734 label734 right734 = true := by decide +kernel
private def label735 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 1 0 false]
private def right735 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok735 : backed 7 g735 label735 right735 = true := by decide +kernel
theorem sym720 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part720.done (Solved 7 T B) :=
  (Book.pair 728 (Book.pair 724 (Book.pair 722 (Book.pair 721 (by_marks (by decide) h ok720) (by_marks (by decide) h ok721)) (Book.pair 723 (by_marks (by decide) h ok722) (by_marks (by decide) h ok723))) (Book.pair 726 (Book.pair 725 (by_marks (by decide) h ok724) (by_marks (by decide) h ok725)) (Book.pair 727 (by_marks (by decide) h ok726) (by_marks (by decide) h ok727)))) (Book.pair 732 (Book.pair 730 (Book.pair 729 (by_marks (by decide) h ok728) (by_marks (by decide) h ok729)) (Book.pair 731 (by_marks (by decide) h ok730) (by_marks (by decide) h ok731))) (Book.pair 734 (Book.pair 733 (by_marks (by decide) h ok732) (by_marks (by decide) h ok733)) (Book.pair 735 (by_marks (by decide) h ok734) (by_marks (by decide) h ok735)))))
private def label736 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private def right736 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok736 : backed 7 g736 label736 right736 = true := by decide +kernel
private def label737 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false]
private def right737 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private theorem ok737 : backed 7 g737 label737 right737 = true := by decide +kernel
private def label738 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 true]
private def right738 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok738 : backed 7 g738 label738 right738 = true := by decide +kernel
private def label739 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 1 true,.aux 1 0 false]
private def right739 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok739 : backed 7 g739 label739 right739 = true := by decide +kernel
private def label740 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 1 true,.aux 0 0 true]
private def right740 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok740 : backed 7 g740 label740 right740 = true := by decide +kernel
private def label741 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true]
private def right741 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok741 : backed 7 g741 label741 right741 = true := by decide +kernel
private def label742 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right742 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok742 : backed 7 g742 label742 right742 = true := by decide +kernel
private def label743 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 1 true,.aux 2 1 true]
private def right743 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok743 : backed 7 g743 label743 right743 = true := by decide +kernel
private def label744 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 1 true,.aux 2 1 true,.aux 1 0 false]
private def right744 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok744 : backed 7 g744 label744 right744 = true := by decide +kernel
private def label745 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 1 0 false]
private def right745 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok745 : backed 7 g745 label745 right745 = true := by decide +kernel
private def label746 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 1 true,.aux 1 0 false]
private def right746 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok746 : backed 7 g746 label746 right746 = true := by decide +kernel
private def label747 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 1 0 false]
private def right747 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok747 : backed 7 g747 label747 right747 = true := by decide +kernel
private def label748 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 true,.aux 2 1 true,.aux 1 0 false]
private def right748 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok748 : backed 7 g748 label748 right748 = true := by decide +kernel
private def label749 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right749 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok749 : backed 7 g749 label749 right749 = true := by decide +kernel
private def label750 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 1 true]
private def right750 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok750 : backed 7 g750 label750 right750 = true := by decide +kernel
private def label751 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right751 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok751 : backed 7 g751 label751 right751 = true := by decide +kernel
theorem sym736 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part736.done (Solved 7 T B) :=
  (Book.pair 744 (Book.pair 740 (Book.pair 738 (Book.pair 737 (by_marks (by decide) h ok736) (by_marks (by decide) h ok737)) (Book.pair 739 (by_marks (by decide) h ok738) (by_marks (by decide) h ok739))) (Book.pair 742 (Book.pair 741 (by_marks (by decide) h ok740) (by_marks (by decide) h ok741)) (Book.pair 743 (by_marks (by decide) h ok742) (by_marks (by decide) h ok743)))) (Book.pair 748 (Book.pair 746 (Book.pair 745 (by_marks (by decide) h ok744) (by_marks (by decide) h ok745)) (Book.pair 747 (by_marks (by decide) h ok746) (by_marks (by decide) h ok747))) (Book.pair 750 (Book.pair 749 (by_marks (by decide) h ok748) (by_marks (by decide) h ok749)) (Book.pair 751 (by_marks (by decide) h ok750) (by_marks (by decide) h ok751)))))
private def label752 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 1,.stem 0 0,.aux 0 1 true]
private def right752 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok752 : backed 7 g752 label752 right752 = true := by decide +kernel
private def label753 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 2 0 false]
private def right753 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 2 0 false]
private theorem ok753 : backed 7 g753 label753 right753 = true := by decide +kernel
private def label754 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 1,.stem 0 0,.aux 2 1 false]
private def right754 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 2 0 false]
private theorem ok754 : backed 7 g754 label754 right754 = true := by decide +kernel
private def label755 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private def right755 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false,.aux 0 0 true]
private theorem ok755 : backed 7 g755 label755 right755 = true := by decide +kernel
private def label756 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false,.aux 0 0 true]
private def right756 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok756 : backed 7 g756 label756 right756 = true := by decide +kernel
private def label757 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 2 1 true,.aux 0 0 true]
private def right757 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false,.aux 0 0 true]
private theorem ok757 : backed 7 g757 label757 right757 = true := by decide +kernel
private def label758 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private def right758 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false,.aux 0 0 true]
private theorem ok758 : backed 7 g758 label758 right758 = true := by decide +kernel
private def label759 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 0,.aux 0 0 false,.aux 0 0 true]
private def right759 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok759 : backed 7 g759 label759 right759 = true := by decide +kernel
private def label760 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 0,.aux 2 1 true,.aux 0 0 true]
private def right760 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false,.aux 0 0 true]
private theorem ok760 : backed 7 g760 label760 right760 = true := by decide +kernel
private def label761 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false,.aux 2 0 false]
private def right761 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 2 0 false]
private theorem ok761 : backed 7 g761 label761 right761 = true := by decide +kernel
private def label762 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right762 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok762 : backed 7 g762 label762 right762 = true := by decide +kernel
private def label763 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right763 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok763 : backed 7 g763 label763 right763 = true := by decide +kernel
private def label764 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 0,.aux 0 0 false,.aux 2 1 false]
private def right764 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 2 0 false]
private theorem ok764 : backed 7 g764 label764 right764 = true := by decide +kernel
private def label765 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 0 0 true]
private def right765 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 0 0 true]
private theorem ok765 : backed 7 g765 label765 right765 = true := by decide +kernel
private def label766 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false]
private def right766 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok766 : backed 7 g766 label766 right766 = true := by decide +kernel
private def label767 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right767 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok767 : backed 7 g767 label767 right767 = true := by decide +kernel
theorem sym752 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part752.done (Solved 7 T B) :=
  (Book.pair 760 (Book.pair 756 (Book.pair 754 (Book.pair 753 (by_marks (by decide) h ok752) (by_marks (by decide) h ok753)) (Book.pair 755 (by_marks (by decide) h ok754) (by_marks (by decide) h ok755))) (Book.pair 758 (Book.pair 757 (by_marks (by decide) h ok756) (by_marks (by decide) h ok757)) (Book.pair 759 (by_marks (by decide) h ok758) (by_marks (by decide) h ok759)))) (Book.pair 764 (Book.pair 762 (Book.pair 761 (by_marks (by decide) h ok760) (by_marks (by decide) h ok761)) (Book.pair 763 (by_marks (by decide) h ok762) (by_marks (by decide) h ok763))) (Book.pair 766 (Book.pair 765 (by_marks (by decide) h ok764) (by_marks (by decide) h ok765)) (Book.pair 767 (by_marks (by decide) h ok766) (by_marks (by decide) h ok767)))))

end MelissenBridge.Graphs.C7
