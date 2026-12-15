import Six.Tab6.Book
import Six.Symbolic

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C6
open Malfatti Coding Coding.Tab6

open MelissenBridge.Model
private theorem one2 (T : Triangle) {g : Graph} {p : Plan} (h : planOK 6 g p = true) :
    (Book.single g).done (Solved 6 T (goal T 6)) := planned T (by decide) h
def planS576 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok576 : planOK 6 g576 planS576 = true := by decide +kernel
def planS577 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok577 : planOK 6 g577 planS577 = true := by decide +kernel
def planS578 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok578 : planOK 6 g578 planS578 = true := by decide +kernel
def planS579 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok579 : planOK 6 g579 planS579 = true := by decide +kernel
def planS580 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 0 false,.aux 1 1 false]⟩
private theorem ok580 : planOK 6 g580 planS580 = true := by decide +kernel
def planS581 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok581 : planOK 6 g581 planS581 = true := by decide +kernel
def planS582 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok582 : planOK 6 g582 planS582 = true := by decide +kernel
def planS583 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 true]⟩
private theorem ok583 : planOK 6 g583 planS583 = true := by decide +kernel
def planS584 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok584 : planOK 6 g584 planS584 = true := by decide +kernel
def planS585 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 false,.aux 1 0 true]⟩
private theorem ok585 : planOK 6 g585 planS585 = true := by decide +kernel
def planS586 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok586 : planOK 6 g586 planS586 = true := by decide +kernel
def planS587 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok587 : planOK 6 g587 planS587 = true := by decide +kernel
def planS588 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 0 false,.aux 1 1 true]⟩
private theorem ok588 : planOK 6 g588 planS588 = true := by decide +kernel
def planS589 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 false,.aux 1 1 true]⟩
private theorem ok589 : planOK 6 g589 planS589 = true := by decide +kernel
def planS590 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok590 : planOK 6 g590 planS590 = true := by decide +kernel
def planS591 : Plan := ⟨0,2,0,[.root,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 true,.aux 1 1 true]⟩
private theorem ok591 : planOK 6 g591 planS591 = true := by decide +kernel
theorem sym576 (T : Triangle) : part576.done (Solved 6 T (goal T 6)) :=
  (Book.pair 584 (Book.pair 580 (Book.pair 578 (Book.pair 577 (one2 T ok576) (one2 T ok577)) (Book.pair 579 (one2 T ok578) (one2 T ok579))) (Book.pair 582 (Book.pair 581 (one2 T ok580) (one2 T ok581)) (Book.pair 583 (one2 T ok582) (one2 T ok583)))) (Book.pair 588 (Book.pair 586 (Book.pair 585 (one2 T ok584) (one2 T ok585)) (Book.pair 587 (one2 T ok586) (one2 T ok587))) (Book.pair 590 (Book.pair 589 (one2 T ok588) (one2 T ok589)) (Book.pair 591 (one2 T ok590) (one2 T ok591)))))
def planS592 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok592 : planOK 6 g592 planS592 = true := by decide +kernel
def planS593 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok593 : planOK 6 g593 planS593 = true := by decide +kernel
def planS594 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok594 : planOK 6 g594 planS594 = true := by decide +kernel
def planS595 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true,.aux 1 1 true]⟩
private theorem ok595 : planOK 6 g595 planS595 = true := by decide +kernel
def planS596 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true,.aux 1 1 true]⟩
private theorem ok596 : planOK 6 g596 planS596 = true := by decide +kernel
def planS597 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok597 : planOK 6 g597 planS597 = true := by decide +kernel
def planS598 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok598 : planOK 6 g598 planS598 = true := by decide +kernel
def planS599 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok599 : planOK 6 g599 planS599 = true := by decide +kernel
def planS600 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok600 : planOK 6 g600 planS600 = true := by decide +kernel
def planS601 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 false,.aux 1 0 true]⟩
private theorem ok601 : planOK 6 g601 planS601 = true := by decide +kernel
def planS602 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok602 : planOK 6 g602 planS602 = true := by decide +kernel
def planS603 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 false,.aux 1 0 true]⟩
private theorem ok603 : planOK 6 g603 planS603 = true := by decide +kernel
def planS604 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 false,.aux 1 0 true]⟩
private theorem ok604 : planOK 6 g604 planS604 = true := by decide +kernel
def planS605 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 false,.aux 1 0 true]⟩
private theorem ok605 : planOK 6 g605 planS605 = true := by decide +kernel
def planS606 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok606 : planOK 6 g606 planS606 = true := by decide +kernel
def planS607 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 false,.aux 1 0 true]⟩
private theorem ok607 : planOK 6 g607 planS607 = true := by decide +kernel
theorem sym592 (T : Triangle) : part592.done (Solved 6 T (goal T 6)) :=
  (Book.pair 600 (Book.pair 596 (Book.pair 594 (Book.pair 593 (one2 T ok592) (one2 T ok593)) (Book.pair 595 (one2 T ok594) (one2 T ok595))) (Book.pair 598 (Book.pair 597 (one2 T ok596) (one2 T ok597)) (Book.pair 599 (one2 T ok598) (one2 T ok599)))) (Book.pair 604 (Book.pair 602 (Book.pair 601 (one2 T ok600) (one2 T ok601)) (Book.pair 603 (one2 T ok602) (one2 T ok603))) (Book.pair 606 (Book.pair 605 (one2 T ok604) (one2 T ok605)) (Book.pair 607 (one2 T ok606) (one2 T ok607)))))
def planS608 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok608 : planOK 6 g608 planS608 = true := by decide +kernel
def planS609 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok609 : planOK 6 g609 planS609 = true := by decide +kernel
def planS610 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok610 : planOK 6 g610 planS610 = true := by decide +kernel
def planS611 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok611 : planOK 6 g611 planS611 = true := by decide +kernel
def planS612 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok612 : planOK 6 g612 planS612 = true := by decide +kernel
def planS613 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok613 : planOK 6 g613 planS613 = true := by decide +kernel
def planS614 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok614 : planOK 6 g614 planS614 = true := by decide +kernel
def planS615 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok615 : planOK 6 g615 planS615 = true := by decide +kernel
def planS616 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok616 : planOK 6 g616 planS616 = true := by decide +kernel
def planS617 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok617 : planOK 6 g617 planS617 = true := by decide +kernel
def planS618 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok618 : planOK 6 g618 planS618 = true := by decide +kernel
def planS619 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok619 : planOK 6 g619 planS619 = true := by decide +kernel
def planS620 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok620 : planOK 6 g620 planS620 = true := by decide +kernel
def planS621 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok621 : planOK 6 g621 planS621 = true := by decide +kernel
def planS622 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok622 : planOK 6 g622 planS622 = true := by decide +kernel
def planS623 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok623 : planOK 6 g623 planS623 = true := by decide +kernel
theorem sym608 (T : Triangle) : part608.done (Solved 6 T (goal T 6)) :=
  (Book.pair 616 (Book.pair 612 (Book.pair 610 (Book.pair 609 (one2 T ok608) (one2 T ok609)) (Book.pair 611 (one2 T ok610) (one2 T ok611))) (Book.pair 614 (Book.pair 613 (one2 T ok612) (one2 T ok613)) (Book.pair 615 (one2 T ok614) (one2 T ok615)))) (Book.pair 620 (Book.pair 618 (Book.pair 617 (one2 T ok616) (one2 T ok617)) (Book.pair 619 (one2 T ok618) (one2 T ok619))) (Book.pair 622 (Book.pair 621 (one2 T ok620) (one2 T ok621)) (Book.pair 623 (one2 T ok622) (one2 T ok623)))))
def planS624 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok624 : planOK 6 g624 planS624 = true := by decide +kernel
def planS625 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok625 : planOK 6 g625 planS625 = true := by decide +kernel
def planS626 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok626 : planOK 6 g626 planS626 = true := by decide +kernel
def planS627 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok627 : planOK 6 g627 planS627 = true := by decide +kernel
def planS628 : Plan := ⟨3,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1]⟩
private theorem ok628 : planOK 6 g628 planS628 = true := by decide +kernel
def planS629 : Plan := ⟨2,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true]⟩
private theorem ok629 : planOK 6 g629 planS629 = true := by decide +kernel
def planS630 : Plan := ⟨2,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 false]⟩
private theorem ok630 : planOK 6 g630 planS630 = true := by decide +kernel
def planS631 : Plan := ⟨2,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 1 true]⟩
private theorem ok631 : planOK 6 g631 planS631 = true := by decide +kernel
def planS632 : Plan := ⟨2,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 1 false]⟩
private theorem ok632 : planOK 6 g632 planS632 = true := by decide +kernel
def planS633 : Plan := ⟨1,0,2,[.root,.stem 2 0,.stem 2 1,.stem 0 0,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok633 : planOK 6 g633 planS633 = true := by decide +kernel
def planS634 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 false]⟩
private theorem ok634 : planOK 6 g634 planS634 = true := by decide +kernel
def planS635 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok635 : planOK 6 g635 planS635 = true := by decide +kernel
def planS636 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok636 : planOK 6 g636 planS636 = true := by decide +kernel
def planS637 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 1 true]⟩
private theorem ok637 : planOK 6 g637 planS637 = true := by decide +kernel
def planS638 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 2 1 true]⟩
private theorem ok638 : planOK 6 g638 planS638 = true := by decide +kernel
def planS639 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok639 : planOK 6 g639 planS639 = true := by decide +kernel
theorem sym624 (T : Triangle) : part624.done (Solved 6 T (goal T 6)) :=
  (Book.pair 632 (Book.pair 628 (Book.pair 626 (Book.pair 625 (one2 T ok624) (one2 T ok625)) (Book.pair 627 (one2 T ok626) (one2 T ok627))) (Book.pair 630 (Book.pair 629 (one2 T ok628) (one2 T ok629)) (Book.pair 631 (one2 T ok630) (one2 T ok631)))) (Book.pair 636 (Book.pair 634 (Book.pair 633 (one2 T ok632) (one2 T ok633)) (Book.pair 635 (one2 T ok634) (one2 T ok635))) (Book.pair 638 (Book.pair 637 (one2 T ok636) (one2 T ok637)) (Book.pair 639 (one2 T ok638) (one2 T ok639)))))
def planS640 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok640 : planOK 6 g640 planS640 = true := by decide +kernel
def planS641 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok641 : planOK 6 g641 planS641 = true := by decide +kernel
def planS642 : Plan := ⟨0,0,2,[.root,.stem 2 0,.stem 2 1,.aux 2 1 true,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok642 : planOK 6 g642 planS642 = true := by decide +kernel
def planS643 : Plan := ⟨0,0,2,[.root,.stem 2 0,.stem 2 1,.aux 2 1 true,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok643 : planOK 6 g643 planS643 = true := by decide +kernel
def planS644 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok644 : planOK 6 g644 planS644 = true := by decide +kernel
def planS645 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 1 true,.aux 2 0 true]⟩
private theorem ok645 : planOK 6 g645 planS645 = true := by decide +kernel
def planS646 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok646 : planOK 6 g646 planS646 = true := by decide +kernel
def planS647 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok647 : planOK 6 g647 planS647 = true := by decide +kernel
def planS648 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok648 : planOK 6 g648 planS648 = true := by decide +kernel
def planS649 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok649 : planOK 6 g649 planS649 = true := by decide +kernel
def planS650 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok650 : planOK 6 g650 planS650 = true := by decide +kernel
def planS651 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok651 : planOK 6 g651 planS651 = true := by decide +kernel
def planS652 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok652 : planOK 6 g652 planS652 = true := by decide +kernel
def planS653 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 true,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok653 : planOK 6 g653 planS653 = true := by decide +kernel
def planS654 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 true,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok654 : planOK 6 g654 planS654 = true := by decide +kernel
def planS655 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 true,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok655 : planOK 6 g655 planS655 = true := by decide +kernel
theorem sym640 (T : Triangle) : part640.done (Solved 6 T (goal T 6)) :=
  (Book.pair 648 (Book.pair 644 (Book.pair 642 (Book.pair 641 (one2 T ok640) (one2 T ok641)) (Book.pair 643 (one2 T ok642) (one2 T ok643))) (Book.pair 646 (Book.pair 645 (one2 T ok644) (one2 T ok645)) (Book.pair 647 (one2 T ok646) (one2 T ok647)))) (Book.pair 652 (Book.pair 650 (Book.pair 649 (one2 T ok648) (one2 T ok649)) (Book.pair 651 (one2 T ok650) (one2 T ok651))) (Book.pair 654 (Book.pair 653 (one2 T ok652) (one2 T ok653)) (Book.pair 655 (one2 T ok654) (one2 T ok655)))))
def planS656 : Plan := ⟨2,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true]⟩
private theorem ok656 : planOK 6 g656 planS656 = true := by decide +kernel
def planS657 : Plan := ⟨2,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 1 true]⟩
private theorem ok657 : planOK 6 g657 planS657 = true := by decide +kernel
def planS658 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true]⟩
private theorem ok658 : planOK 6 g658 planS658 = true := by decide +kernel
def planS659 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok659 : planOK 6 g659 planS659 = true := by decide +kernel
def planS660 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 1 true,.aux 0 0 true]⟩
private theorem ok660 : planOK 6 g660 planS660 = true := by decide +kernel
def planS661 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok661 : planOK 6 g661 planS661 = true := by decide +kernel
def planS662 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok662 : planOK 6 g662 planS662 = true := by decide +kernel
def planS663 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok663 : planOK 6 g663 planS663 = true := by decide +kernel
def planS664 : Plan := ⟨0,0,2,[.root,.stem 2 0,.stem 2 1,.aux 2 1 true,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok664 : planOK 6 g664 planS664 = true := by decide +kernel
def planS665 : Plan := ⟨0,0,2,[.root,.stem 2 0,.stem 2 1,.aux 2 1 true,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok665 : planOK 6 g665 planS665 = true := by decide +kernel
def planS666 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok666 : planOK 6 g666 planS666 = true := by decide +kernel
def planS667 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok667 : planOK 6 g667 planS667 = true := by decide +kernel
def planS668 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok668 : planOK 6 g668 planS668 = true := by decide +kernel
def planS669 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok669 : planOK 6 g669 planS669 = true := by decide +kernel
def planS670 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok670 : planOK 6 g670 planS670 = true := by decide +kernel
def planS671 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok671 : planOK 6 g671 planS671 = true := by decide +kernel
theorem sym656 (T : Triangle) : part656.done (Solved 6 T (goal T 6)) :=
  (Book.pair 664 (Book.pair 660 (Book.pair 658 (Book.pair 657 (one2 T ok656) (one2 T ok657)) (Book.pair 659 (one2 T ok658) (one2 T ok659))) (Book.pair 662 (Book.pair 661 (one2 T ok660) (one2 T ok661)) (Book.pair 663 (one2 T ok662) (one2 T ok663)))) (Book.pair 668 (Book.pair 666 (Book.pair 665 (one2 T ok664) (one2 T ok665)) (Book.pair 667 (one2 T ok666) (one2 T ok667))) (Book.pair 670 (Book.pair 669 (one2 T ok668) (one2 T ok669)) (Book.pair 671 (one2 T ok670) (one2 T ok671)))))
def planS672 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok672 : planOK 6 g672 planS672 = true := by decide +kernel
def planS673 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 true,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok673 : planOK 6 g673 planS673 = true := by decide +kernel
def planS674 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 true,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok674 : planOK 6 g674 planS674 = true := by decide +kernel
def planS675 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 true,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok675 : planOK 6 g675 planS675 = true := by decide +kernel
def planS676 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok676 : planOK 6 g676 planS676 = true := by decide +kernel
def planS677 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok677 : planOK 6 g677 planS677 = true := by decide +kernel
def planS678 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok678 : planOK 6 g678 planS678 = true := by decide +kernel
def planS679 : Plan := ⟨0,0,2,[.root,.stem 2 0,.stem 2 1,.aux 2 1 true,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok679 : planOK 6 g679 planS679 = true := by decide +kernel
def planS680 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok680 : planOK 6 g680 planS680 = true := by decide +kernel
def planS681 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok681 : planOK 6 g681 planS681 = true := by decide +kernel
def planS682 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok682 : planOK 6 g682 planS682 = true := by decide +kernel
def planS683 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 true,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok683 : planOK 6 g683 planS683 = true := by decide +kernel
def planS684 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 true,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok684 : planOK 6 g684 planS684 = true := by decide +kernel
def planS685 : Plan := ⟨3,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1]⟩
private theorem ok685 : planOK 6 g685 planS685 = true := by decide +kernel
def planS686 : Plan := ⟨2,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true]⟩
private theorem ok686 : planOK 6 g686 planS686 = true := by decide +kernel
def planS687 : Plan := ⟨2,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false]⟩
private theorem ok687 : planOK 6 g687 planS687 = true := by decide +kernel
theorem sym672 (T : Triangle) : part672.done (Solved 6 T (goal T 6)) :=
  (Book.pair 680 (Book.pair 676 (Book.pair 674 (Book.pair 673 (one2 T ok672) (one2 T ok673)) (Book.pair 675 (one2 T ok674) (one2 T ok675))) (Book.pair 678 (Book.pair 677 (one2 T ok676) (one2 T ok677)) (Book.pair 679 (one2 T ok678) (one2 T ok679)))) (Book.pair 684 (Book.pair 682 (Book.pair 681 (one2 T ok680) (one2 T ok681)) (Book.pair 683 (one2 T ok682) (one2 T ok683))) (Book.pair 686 (Book.pair 685 (one2 T ok684) (one2 T ok685)) (Book.pair 687 (one2 T ok686) (one2 T ok687)))))
def planS688 : Plan := ⟨2,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false]⟩
private theorem ok688 : planOK 6 g688 planS688 = true := by decide +kernel
def planS689 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 false]⟩
private theorem ok689 : planOK 6 g689 planS689 = true := by decide +kernel
def planS690 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok690 : planOK 6 g690 planS690 = true := by decide +kernel
def planS691 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok691 : planOK 6 g691 planS691 = true := by decide +kernel
def planS692 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok692 : planOK 6 g692 planS692 = true := by decide +kernel
def planS693 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok693 : planOK 6 g693 planS693 = true := by decide +kernel
def planS694 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok694 : planOK 6 g694 planS694 = true := by decide +kernel
def planS695 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok695 : planOK 6 g695 planS695 = true := by decide +kernel
def planS696 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok696 : planOK 6 g696 planS696 = true := by decide +kernel
def planS697 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok697 : planOK 6 g697 planS697 = true := by decide +kernel
def planS698 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok698 : planOK 6 g698 planS698 = true := by decide +kernel
def planS699 : Plan := ⟨3,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 2,.stem 0 0,.stem 0 1]⟩
private theorem ok699 : planOK 6 g699 planS699 = true := by decide +kernel
def planS700 : Plan := ⟨2,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 2 0 true]⟩
private theorem ok700 : planOK 6 g700 planS700 = true := by decide +kernel
def planS701 : Plan := ⟨2,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 false]⟩
private theorem ok701 : planOK 6 g701 planS701 = true := by decide +kernel
def planS702 : Plan := ⟨2,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 1 false]⟩
private theorem ok702 : planOK 6 g702 planS702 = true := by decide +kernel
def planS703 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 2 0 true,.aux 0 0 false]⟩
private theorem ok703 : planOK 6 g703 planS703 = true := by decide +kernel
theorem sym688 (T : Triangle) : part688.done (Solved 6 T (goal T 6)) :=
  (Book.pair 696 (Book.pair 692 (Book.pair 690 (Book.pair 689 (one2 T ok688) (one2 T ok689)) (Book.pair 691 (one2 T ok690) (one2 T ok691))) (Book.pair 694 (Book.pair 693 (one2 T ok692) (one2 T ok693)) (Book.pair 695 (one2 T ok694) (one2 T ok695)))) (Book.pair 700 (Book.pair 698 (Book.pair 697 (one2 T ok696) (one2 T ok697)) (Book.pair 699 (one2 T ok698) (one2 T ok699))) (Book.pair 702 (Book.pair 701 (one2 T ok700) (one2 T ok701)) (Book.pair 703 (one2 T ok702) (one2 T ok703)))))
def planS704 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok704 : planOK 6 g704 planS704 = true := by decide +kernel
def planS705 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok705 : planOK 6 g705 planS705 = true := by decide +kernel
def planS706 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok706 : planOK 6 g706 planS706 = true := by decide +kernel
def planS707 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok707 : planOK 6 g707 planS707 = true := by decide +kernel
def planS708 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok708 : planOK 6 g708 planS708 = true := by decide +kernel
def planS709 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok709 : planOK 6 g709 planS709 = true := by decide +kernel
def planS710 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok710 : planOK 6 g710 planS710 = true := by decide +kernel
def planS711 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok711 : planOK 6 g711 planS711 = true := by decide +kernel
def planS712 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok712 : planOK 6 g712 planS712 = true := by decide +kernel
def planS713 : Plan := ⟨2,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false]⟩
private theorem ok713 : planOK 6 g713 planS713 = true := by decide +kernel
def planS714 : Plan := ⟨2,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true]⟩
private theorem ok714 : planOK 6 g714 planS714 = true := by decide +kernel
def planS715 : Plan := ⟨2,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 true]⟩
private theorem ok715 : planOK 6 g715 planS715 = true := by decide +kernel
def planS716 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 1 0 false]⟩
private theorem ok716 : planOK 6 g716 planS716 = true := by decide +kernel
def planS717 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true]⟩
private theorem ok717 : planOK 6 g717 planS717 = true := by decide +kernel
def planS718 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false]⟩
private theorem ok718 : planOK 6 g718 planS718 = true := by decide +kernel
def planS719 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok719 : planOK 6 g719 planS719 = true := by decide +kernel
theorem sym704 (T : Triangle) : part704.done (Solved 6 T (goal T 6)) :=
  (Book.pair 712 (Book.pair 708 (Book.pair 706 (Book.pair 705 (one2 T ok704) (one2 T ok705)) (Book.pair 707 (one2 T ok706) (one2 T ok707))) (Book.pair 710 (Book.pair 709 (one2 T ok708) (one2 T ok709)) (Book.pair 711 (one2 T ok710) (one2 T ok711)))) (Book.pair 716 (Book.pair 714 (Book.pair 713 (one2 T ok712) (one2 T ok713)) (Book.pair 715 (one2 T ok714) (one2 T ok715))) (Book.pair 718 (Book.pair 717 (one2 T ok716) (one2 T ok717)) (Book.pair 719 (one2 T ok718) (one2 T ok719)))))
def planS720 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok720 : planOK 6 g720 planS720 = true := by decide +kernel
def planS721 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok721 : planOK 6 g721 planS721 = true := by decide +kernel
def planS722 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 1 0 false]⟩
private theorem ok722 : planOK 6 g722 planS722 = true := by decide +kernel
def planS723 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 1 0 false]⟩
private theorem ok723 : planOK 6 g723 planS723 = true := by decide +kernel
def planS724 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok724 : planOK 6 g724 planS724 = true := by decide +kernel
def planS725 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok725 : planOK 6 g725 planS725 = true := by decide +kernel
def planS726 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok726 : planOK 6 g726 planS726 = true := by decide +kernel
def planS727 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok727 : planOK 6 g727 planS727 = true := by decide +kernel
def planS728 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok728 : planOK 6 g728 planS728 = true := by decide +kernel
def planS729 : Plan := ⟨2,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]⟩
private theorem ok729 : planOK 6 g729 planS729 = true := by decide +kernel
def planS730 : Plan := ⟨2,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 1 true]⟩
private theorem ok730 : planOK 6 g730 planS730 = true := by decide +kernel
def planS731 : Plan := ⟨2,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 2 0 false]⟩
private theorem ok731 : planOK 6 g731 planS731 = true := by decide +kernel
def planS732 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 2 0 true,.aux 0 0 true]⟩
private theorem ok732 : planOK 6 g732 planS732 = true := by decide +kernel
def planS733 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok733 : planOK 6 g733 planS733 = true := by decide +kernel
def planS734 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 2 0 true,.aux 2 0 false]⟩
private theorem ok734 : planOK 6 g734 planS734 = true := by decide +kernel
def planS735 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok735 : planOK 6 g735 planS735 = true := by decide +kernel
theorem sym720 (T : Triangle) : part720.done (Solved 6 T (goal T 6)) :=
  (Book.pair 728 (Book.pair 724 (Book.pair 722 (Book.pair 721 (one2 T ok720) (one2 T ok721)) (Book.pair 723 (one2 T ok722) (one2 T ok723))) (Book.pair 726 (Book.pair 725 (one2 T ok724) (one2 T ok725)) (Book.pair 727 (one2 T ok726) (one2 T ok727)))) (Book.pair 732 (Book.pair 730 (Book.pair 729 (one2 T ok728) (one2 T ok729)) (Book.pair 731 (one2 T ok730) (one2 T ok731))) (Book.pair 734 (Book.pair 733 (one2 T ok732) (one2 T ok733)) (Book.pair 735 (one2 T ok734) (one2 T ok735)))))
def planS736 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false,.aux 2 0 false]⟩
private theorem ok736 : planOK 6 g736 planS736 = true := by decide +kernel
def planS737 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok737 : planOK 6 g737 planS737 = true := by decide +kernel
def planS738 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true,.aux 2 0 false]⟩
private theorem ok738 : planOK 6 g738 planS738 = true := by decide +kernel
def planS739 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok739 : planOK 6 g739 planS739 = true := by decide +kernel
def planS740 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok740 : planOK 6 g740 planS740 = true := by decide +kernel
def planS741 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok741 : planOK 6 g741 planS741 = true := by decide +kernel
def planS742 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true,.aux 2 0 false]⟩
private theorem ok742 : planOK 6 g742 planS742 = true := by decide +kernel
def planS743 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok743 : planOK 6 g743 planS743 = true := by decide +kernel
def planS744 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok744 : planOK 6 g744 planS744 = true := by decide +kernel
def planS745 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 0 0 true]⟩
private theorem ok745 : planOK 6 g745 planS745 = true := by decide +kernel
def planS746 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok746 : planOK 6 g746 planS746 = true := by decide +kernel
def planS747 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok747 : planOK 6 g747 planS747 = true := by decide +kernel
def planS748 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok748 : planOK 6 g748 planS748 = true := by decide +kernel
def planS749 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok749 : planOK 6 g749 planS749 = true := by decide +kernel
def planS750 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok750 : planOK 6 g750 planS750 = true := by decide +kernel
def planS751 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok751 : planOK 6 g751 planS751 = true := by decide +kernel
theorem sym736 (T : Triangle) : part736.done (Solved 6 T (goal T 6)) :=
  (Book.pair 744 (Book.pair 740 (Book.pair 738 (Book.pair 737 (one2 T ok736) (one2 T ok737)) (Book.pair 739 (one2 T ok738) (one2 T ok739))) (Book.pair 742 (Book.pair 741 (one2 T ok740) (one2 T ok741)) (Book.pair 743 (one2 T ok742) (one2 T ok743)))) (Book.pair 748 (Book.pair 746 (Book.pair 745 (one2 T ok744) (one2 T ok745)) (Book.pair 747 (one2 T ok746) (one2 T ok747))) (Book.pair 750 (Book.pair 749 (one2 T ok748) (one2 T ok749)) (Book.pair 751 (one2 T ok750) (one2 T ok751)))))
def planS752 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok752 : planOK 6 g752 planS752 = true := by decide +kernel
def planS753 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok753 : planOK 6 g753 planS753 = true := by decide +kernel
def planS754 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 false,.aux 2 0 true]⟩
private theorem ok754 : planOK 6 g754 planS754 = true := by decide +kernel
def planS755 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok755 : planOK 6 g755 planS755 = true := by decide +kernel
def planS756 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok756 : planOK 6 g756 planS756 = true := by decide +kernel
def planS757 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok757 : planOK 6 g757 planS757 = true := by decide +kernel
def planS758 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok758 : planOK 6 g758 planS758 = true := by decide +kernel
def planS759 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok759 : planOK 6 g759 planS759 = true := by decide +kernel
def planS760 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok760 : planOK 6 g760 planS760 = true := by decide +kernel
def planS761 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 true,.aux 2 0 false]⟩
private theorem ok761 : planOK 6 g761 planS761 = true := by decide +kernel
def planS762 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok762 : planOK 6 g762 planS762 = true := by decide +kernel
def planS763 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok763 : planOK 6 g763 planS763 = true := by decide +kernel
def planS764 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok764 : planOK 6 g764 planS764 = true := by decide +kernel
def planS765 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok765 : planOK 6 g765 planS765 = true := by decide +kernel
def planS766 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 false,.aux 2 0 true]⟩
private theorem ok766 : planOK 6 g766 planS766 = true := by decide +kernel
def planS767 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok767 : planOK 6 g767 planS767 = true := by decide +kernel
theorem sym752 (T : Triangle) : part752.done (Solved 6 T (goal T 6)) :=
  (Book.pair 760 (Book.pair 756 (Book.pair 754 (Book.pair 753 (one2 T ok752) (one2 T ok753)) (Book.pair 755 (one2 T ok754) (one2 T ok755))) (Book.pair 758 (Book.pair 757 (one2 T ok756) (one2 T ok757)) (Book.pair 759 (one2 T ok758) (one2 T ok759)))) (Book.pair 764 (Book.pair 762 (Book.pair 761 (one2 T ok760) (one2 T ok761)) (Book.pair 763 (one2 T ok762) (one2 T ok763))) (Book.pair 766 (Book.pair 765 (one2 T ok764) (one2 T ok765)) (Book.pair 767 (one2 T ok766) (one2 T ok767)))))
def planS768 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok768 : planOK 6 g768 planS768 = true := by decide +kernel
def planS769 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok769 : planOK 6 g769 planS769 = true := by decide +kernel
def planS770 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok770 : planOK 6 g770 planS770 = true := by decide +kernel
def planS771 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok771 : planOK 6 g771 planS771 = true := by decide +kernel
def planS772 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok772 : planOK 6 g772 planS772 = true := by decide +kernel
def planS773 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok773 : planOK 6 g773 planS773 = true := by decide +kernel
def planS774 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok774 : planOK 6 g774 planS774 = true := by decide +kernel
def planS775 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok775 : planOK 6 g775 planS775 = true := by decide +kernel
def planS776 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok776 : planOK 6 g776 planS776 = true := by decide +kernel
def planS777 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok777 : planOK 6 g777 planS777 = true := by decide +kernel
def planS778 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok778 : planOK 6 g778 planS778 = true := by decide +kernel
def planS779 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok779 : planOK 6 g779 planS779 = true := by decide +kernel
def planS780 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok780 : planOK 6 g780 planS780 = true := by decide +kernel
def planS781 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok781 : planOK 6 g781 planS781 = true := by decide +kernel
def planS782 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok782 : planOK 6 g782 planS782 = true := by decide +kernel
def planS783 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok783 : planOK 6 g783 planS783 = true := by decide +kernel
theorem sym768 (T : Triangle) : part768.done (Solved 6 T (goal T 6)) :=
  (Book.pair 776 (Book.pair 772 (Book.pair 770 (Book.pair 769 (one2 T ok768) (one2 T ok769)) (Book.pair 771 (one2 T ok770) (one2 T ok771))) (Book.pair 774 (Book.pair 773 (one2 T ok772) (one2 T ok773)) (Book.pair 775 (one2 T ok774) (one2 T ok775)))) (Book.pair 780 (Book.pair 778 (Book.pair 777 (one2 T ok776) (one2 T ok777)) (Book.pair 779 (one2 T ok778) (one2 T ok779))) (Book.pair 782 (Book.pair 781 (one2 T ok780) (one2 T ok781)) (Book.pair 783 (one2 T ok782) (one2 T ok783)))))
def planS784 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok784 : planOK 6 g784 planS784 = true := by decide +kernel
def planS785 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok785 : planOK 6 g785 planS785 = true := by decide +kernel
def planS786 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok786 : planOK 6 g786 planS786 = true := by decide +kernel
def planS787 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok787 : planOK 6 g787 planS787 = true := by decide +kernel
def planS788 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok788 : planOK 6 g788 planS788 = true := by decide +kernel
def planS789 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok789 : planOK 6 g789 planS789 = true := by decide +kernel
def planS790 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok790 : planOK 6 g790 planS790 = true := by decide +kernel
def planS791 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok791 : planOK 6 g791 planS791 = true := by decide +kernel
def planS792 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok792 : planOK 6 g792 planS792 = true := by decide +kernel
def planS793 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok793 : planOK 6 g793 planS793 = true := by decide +kernel
def planS794 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok794 : planOK 6 g794 planS794 = true := by decide +kernel
def planS795 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok795 : planOK 6 g795 planS795 = true := by decide +kernel
def planS796 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok796 : planOK 6 g796 planS796 = true := by decide +kernel
def planS797 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok797 : planOK 6 g797 planS797 = true := by decide +kernel
def planS798 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok798 : planOK 6 g798 planS798 = true := by decide +kernel
def planS799 : Plan := ⟨3,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1]⟩
private theorem ok799 : planOK 6 g799 planS799 = true := by decide +kernel
theorem sym784 (T : Triangle) : part784.done (Solved 6 T (goal T 6)) :=
  (Book.pair 792 (Book.pair 788 (Book.pair 786 (Book.pair 785 (one2 T ok784) (one2 T ok785)) (Book.pair 787 (one2 T ok786) (one2 T ok787))) (Book.pair 790 (Book.pair 789 (one2 T ok788) (one2 T ok789)) (Book.pair 791 (one2 T ok790) (one2 T ok791)))) (Book.pair 796 (Book.pair 794 (Book.pair 793 (one2 T ok792) (one2 T ok793)) (Book.pair 795 (one2 T ok794) (one2 T ok795))) (Book.pair 798 (Book.pair 797 (one2 T ok796) (one2 T ok797)) (Book.pair 799 (one2 T ok798) (one2 T ok799)))))
def planS800 : Plan := ⟨2,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false]⟩
private theorem ok800 : planOK 6 g800 planS800 = true := by decide +kernel
def planS801 : Plan := ⟨2,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false]⟩
private theorem ok801 : planOK 6 g801 planS801 = true := by decide +kernel
def planS802 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok802 : planOK 6 g802 planS802 = true := by decide +kernel
def planS803 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok803 : planOK 6 g803 planS803 = true := by decide +kernel
def planS804 : Plan := ⟨3,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 2,.stem 0 0,.stem 0 1]⟩
private theorem ok804 : planOK 6 g804 planS804 = true := by decide +kernel
def planS805 : Plan := ⟨2,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 false]⟩
private theorem ok805 : planOK 6 g805 planS805 = true := by decide +kernel
def planS806 : Plan := ⟨2,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 1 false]⟩
private theorem ok806 : planOK 6 g806 planS806 = true := by decide +kernel
def planS807 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok807 : planOK 6 g807 planS807 = true := by decide +kernel
def planS808 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok808 : planOK 6 g808 planS808 = true := by decide +kernel
def planS809 : Plan := ⟨2,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false]⟩
private theorem ok809 : planOK 6 g809 planS809 = true := by decide +kernel
def planS810 : Plan := ⟨2,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true]⟩
private theorem ok810 : planOK 6 g810 planS810 = true := by decide +kernel
def planS811 : Plan := ⟨2,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 1 false]⟩
private theorem ok811 : planOK 6 g811 planS811 = true := by decide +kernel
def planS812 : Plan := ⟨2,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 true]⟩
private theorem ok812 : planOK 6 g812 planS812 = true := by decide +kernel
def planS813 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false]⟩
private theorem ok813 : planOK 6 g813 planS813 = true := by decide +kernel
def planS814 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok814 : planOK 6 g814 planS814 = true := by decide +kernel
def planS815 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 1 false]⟩
private theorem ok815 : planOK 6 g815 planS815 = true := by decide +kernel
theorem sym800 (T : Triangle) : part800.done (Solved 6 T (goal T 6)) :=
  (Book.pair 808 (Book.pair 804 (Book.pair 802 (Book.pair 801 (one2 T ok800) (one2 T ok801)) (Book.pair 803 (one2 T ok802) (one2 T ok803))) (Book.pair 806 (Book.pair 805 (one2 T ok804) (one2 T ok805)) (Book.pair 807 (one2 T ok806) (one2 T ok807)))) (Book.pair 812 (Book.pair 810 (Book.pair 809 (one2 T ok808) (one2 T ok809)) (Book.pair 811 (one2 T ok810) (one2 T ok811))) (Book.pair 814 (Book.pair 813 (one2 T ok812) (one2 T ok813)) (Book.pair 815 (one2 T ok814) (one2 T ok815)))))
def planS816 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok816 : planOK 6 g816 planS816 = true := by decide +kernel
def planS817 : Plan := ⟨2,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 1 0 false]⟩
private theorem ok817 : planOK 6 g817 planS817 = true := by decide +kernel
def planS818 : Plan := ⟨2,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]⟩
private theorem ok818 : planOK 6 g818 planS818 = true := by decide +kernel
def planS819 : Plan := ⟨2,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 1 true]⟩
private theorem ok819 : planOK 6 g819 planS819 = true := by decide +kernel
def planS820 : Plan := ⟨2,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 1 0 true]⟩
private theorem ok820 : planOK 6 g820 planS820 = true := by decide +kernel
def planS821 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false,.aux 1 0 false]⟩
private theorem ok821 : planOK 6 g821 planS821 = true := by decide +kernel
def planS822 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok822 : planOK 6 g822 planS822 = true := by decide +kernel
def planS823 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false,.aux 1 0 true]⟩
private theorem ok823 : planOK 6 g823 planS823 = true := by decide +kernel
def planS824 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok824 : planOK 6 g824 planS824 = true := by decide +kernel
def planS825 : Plan := ⟨1,2,0,[.root,.stem 1 0,.stem 1 1,.stem 0 0,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok825 : planOK 6 g825 planS825 = true := by decide +kernel
def planS826 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 0 0 true]⟩
private theorem ok826 : planOK 6 g826 planS826 = true := by decide +kernel
def planS827 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok827 : planOK 6 g827 planS827 = true := by decide +kernel
def planS828 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok828 : planOK 6 g828 planS828 = true := by decide +kernel
def planS829 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 1 false]⟩
private theorem ok829 : planOK 6 g829 planS829 = true := by decide +kernel
def planS830 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 1 false]⟩
private theorem ok830 : planOK 6 g830 planS830 = true := by decide +kernel
def planS831 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok831 : planOK 6 g831 planS831 = true := by decide +kernel
theorem sym816 (T : Triangle) : part816.done (Solved 6 T (goal T 6)) :=
  (Book.pair 824 (Book.pair 820 (Book.pair 818 (Book.pair 817 (one2 T ok816) (one2 T ok817)) (Book.pair 819 (one2 T ok818) (one2 T ok819))) (Book.pair 822 (Book.pair 821 (one2 T ok820) (one2 T ok821)) (Book.pair 823 (one2 T ok822) (one2 T ok823)))) (Book.pair 828 (Book.pair 826 (Book.pair 825 (one2 T ok824) (one2 T ok825)) (Book.pair 827 (one2 T ok826) (one2 T ok827))) (Book.pair 830 (Book.pair 829 (one2 T ok828) (one2 T ok829)) (Book.pair 831 (one2 T ok830) (one2 T ok831)))))
def planS832 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok832 : planOK 6 g832 planS832 = true := by decide +kernel
def planS833 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok833 : planOK 6 g833 planS833 = true := by decide +kernel
def planS834 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok834 : planOK 6 g834 planS834 = true := by decide +kernel
def planS835 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok835 : planOK 6 g835 planS835 = true := by decide +kernel
def planS836 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok836 : planOK 6 g836 planS836 = true := by decide +kernel
def planS837 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false,.aux 0 0 true]⟩
private theorem ok837 : planOK 6 g837 planS837 = true := by decide +kernel
def planS838 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok838 : planOK 6 g838 planS838 = true := by decide +kernel
def planS839 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok839 : planOK 6 g839 planS839 = true := by decide +kernel
def planS840 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok840 : planOK 6 g840 planS840 = true := by decide +kernel
def planS841 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok841 : planOK 6 g841 planS841 = true := by decide +kernel
def planS842 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false,.aux 1 0 true]⟩
private theorem ok842 : planOK 6 g842 planS842 = true := by decide +kernel
def planS843 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok843 : planOK 6 g843 planS843 = true := by decide +kernel
def planS844 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 1 0 true]⟩
private theorem ok844 : planOK 6 g844 planS844 = true := by decide +kernel
def planS845 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok845 : planOK 6 g845 planS845 = true := by decide +kernel
def planS846 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok846 : planOK 6 g846 planS846 = true := by decide +kernel
def planS847 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok847 : planOK 6 g847 planS847 = true := by decide +kernel
theorem sym832 (T : Triangle) : part832.done (Solved 6 T (goal T 6)) :=
  (Book.pair 840 (Book.pair 836 (Book.pair 834 (Book.pair 833 (one2 T ok832) (one2 T ok833)) (Book.pair 835 (one2 T ok834) (one2 T ok835))) (Book.pair 838 (Book.pair 837 (one2 T ok836) (one2 T ok837)) (Book.pair 839 (one2 T ok838) (one2 T ok839)))) (Book.pair 844 (Book.pair 842 (Book.pair 841 (one2 T ok840) (one2 T ok841)) (Book.pair 843 (one2 T ok842) (one2 T ok843))) (Book.pair 846 (Book.pair 845 (one2 T ok844) (one2 T ok845)) (Book.pair 847 (one2 T ok846) (one2 T ok847)))))
def planS848 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok848 : planOK 6 g848 planS848 = true := by decide +kernel
def planS849 : Plan := ⟨0,2,0,[.root,.stem 1 0,.stem 1 1,.aux 1 1 false,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok849 : planOK 6 g849 planS849 = true := by decide +kernel
def planS850 : Plan := ⟨0,2,0,[.root,.stem 1 0,.stem 1 1,.aux 1 1 false,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok850 : planOK 6 g850 planS850 = true := by decide +kernel
def planS851 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok851 : planOK 6 g851 planS851 = true := by decide +kernel
def planS852 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 1 false,.aux 1 0 false]⟩
private theorem ok852 : planOK 6 g852 planS852 = true := by decide +kernel
def planS853 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok853 : planOK 6 g853 planS853 = true := by decide +kernel
def planS854 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok854 : planOK 6 g854 planS854 = true := by decide +kernel
def planS855 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok855 : planOK 6 g855 planS855 = true := by decide +kernel
def planS856 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok856 : planOK 6 g856 planS856 = true := by decide +kernel
def planS857 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok857 : planOK 6 g857 planS857 = true := by decide +kernel
def planS858 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok858 : planOK 6 g858 planS858 = true := by decide +kernel
def planS859 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok859 : planOK 6 g859 planS859 = true := by decide +kernel
def planS860 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 false,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok860 : planOK 6 g860 planS860 = true := by decide +kernel
def planS861 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 false,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok861 : planOK 6 g861 planS861 = true := by decide +kernel
def planS862 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 false,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok862 : planOK 6 g862 planS862 = true := by decide +kernel
def planS863 : Plan := ⟨0,2,0,[.root,.stem 1 0,.stem 1 1,.aux 1 1 false,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok863 : planOK 6 g863 planS863 = true := by decide +kernel
theorem sym848 (T : Triangle) : part848.done (Solved 6 T (goal T 6)) :=
  (Book.pair 856 (Book.pair 852 (Book.pair 850 (Book.pair 849 (one2 T ok848) (one2 T ok849)) (Book.pair 851 (one2 T ok850) (one2 T ok851))) (Book.pair 854 (Book.pair 853 (one2 T ok852) (one2 T ok853)) (Book.pair 855 (one2 T ok854) (one2 T ok855)))) (Book.pair 860 (Book.pair 858 (Book.pair 857 (one2 T ok856) (one2 T ok857)) (Book.pair 859 (one2 T ok858) (one2 T ok859))) (Book.pair 862 (Book.pair 861 (one2 T ok860) (one2 T ok861)) (Book.pair 863 (one2 T ok862) (one2 T ok863)))))

end MelissenBridge.Graphs.C6
