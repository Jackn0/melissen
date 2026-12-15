import T.Bills
import T.Tab7.Book

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C7
open Malfatti Coding Coding.Tab7
open MelissenBridge.Model MelissenBridge.Further
private def label768 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false]
private def right768 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok768 : backed 7 g768 label768 right768 = true := by decide +kernel
private def label769 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right769 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok769 : backed 7 g769 label769 right769 = true := by decide +kernel
private def label770 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false]
private def right770 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok770 : backed 7 g770 label770 right770 = true := by decide +kernel
private def label771 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right771 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok771 : backed 7 g771 label771 right771 = true := by decide +kernel
private def label772 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 false,.aux 1 0 false]
private def right772 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok772 : backed 7 g772 label772 right772 = true := by decide +kernel
private def label773 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 false,.aux 1 0 false]
private def right773 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok773 : backed 7 g773 label773 right773 = true := by decide +kernel
private def label774 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 true,.aux 1 0 false,.aux 1 0 false]
private def right774 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok774 : backed 7 g774 label774 right774 = true := by decide +kernel
private def label775 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 true,.aux 1 0 false,.aux 1 0 false]
private def right775 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok775 : backed 7 g775 label775 right775 = true := by decide +kernel
private def label776 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 false,.aux 2 0 true]
private def right776 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 2 0 false]
private theorem ok776 : backed 7 g776 label776 right776 = true := by decide +kernel
private def label777 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 false,.aux 1 0 false]
private def right777 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok777 : backed 7 g777 label777 right777 = true := by decide +kernel
private def label778 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 true,.aux 1 0 false,.aux 1 0 false]
private def right778 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok778 : backed 7 g778 label778 right778 = true := by decide +kernel
private def label779 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 true,.aux 1 0 false,.aux 2 1 true]
private def right779 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 2 0 false]
private theorem ok779 : backed 7 g779 label779 right779 = true := by decide +kernel
private def label780 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right780 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok780 : backed 7 g780 label780 right780 = true := by decide +kernel
private def label781 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right781 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok781 : backed 7 g781 label781 right781 = true := by decide +kernel
private def label782 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right782 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok782 : backed 7 g782 label782 right782 = true := by decide +kernel
private def label783 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right783 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok783 : backed 7 g783 label783 right783 = true := by decide +kernel
theorem sym768 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part768.done (Solved 7 T B) :=
  (Book.pair 776 (Book.pair 772 (Book.pair 770 (Book.pair 769 (by_marks (by decide) h ok768) (by_marks (by decide) h ok769)) (Book.pair 771 (by_marks (by decide) h ok770) (by_marks (by decide) h ok771))) (Book.pair 774 (Book.pair 773 (by_marks (by decide) h ok772) (by_marks (by decide) h ok773)) (Book.pair 775 (by_marks (by decide) h ok774) (by_marks (by decide) h ok775)))) (Book.pair 780 (Book.pair 778 (Book.pair 777 (by_marks (by decide) h ok776) (by_marks (by decide) h ok777)) (Book.pair 779 (by_marks (by decide) h ok778) (by_marks (by decide) h ok779))) (Book.pair 782 (Book.pair 781 (by_marks (by decide) h ok780) (by_marks (by decide) h ok781)) (Book.pair 783 (by_marks (by decide) h ok782) (by_marks (by decide) h ok783)))))
private def label784 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 true,.aux 2 0 false]
private def right784 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 2 0 false]
private theorem ok784 : backed 7 g784 label784 right784 = true := by decide +kernel
private def label785 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right785 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok785 : backed 7 g785 label785 right785 = true := by decide +kernel
private def label786 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right786 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok786 : backed 7 g786 label786 right786 = true := by decide +kernel
private def label787 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 0,.aux 0 0 true,.aux 2 1 false]
private def right787 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 2 0 false]
private theorem ok787 : backed 7 g787 label787 right787 = true := by decide +kernel
private def label788 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1]
private def right788 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1]
private theorem ok788 : backed 7 g788 label788 right788 = true := by decide +kernel
private def label789 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true]
private def right789 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true]
private theorem ok789 : backed 7 g789 label789 right789 = true := by decide +kernel
private def label790 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right790 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok790 : backed 7 g790 label790 right790 = true := by decide +kernel
private def label791 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false]
private def right791 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok791 : backed 7 g791 label791 right791 = true := by decide +kernel
private def label792 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 false]
private def right792 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok792 : backed 7 g792 label792 right792 = true := by decide +kernel
private def label793 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true]
private def right793 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok793 : backed 7 g793 label793 right793 = true := by decide +kernel
private def label794 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right794 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok794 : backed 7 g794 label794 right794 = true := by decide +kernel
private def label795 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true]
private def right795 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok795 : backed 7 g795 label795 right795 = true := by decide +kernel
private def label796 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right796 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok796 : backed 7 g796 label796 right796 = true := by decide +kernel
private def label797 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 2,.stem 0 0,.stem 0 1]
private def right797 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 2,.stem 0 0,.stem 0 1]
private theorem ok797 : backed 7 g797 label797 right797 = true := by decide +kernel
private def label798 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 2,.stem 0 0,.stem 0 1]
private def right798 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 2,.stem 0 0,.stem 0 1]
private theorem ok798 : backed 7 g798 label798 right798 = true := by decide +kernel
private def label799 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 2 0 true]
private def right799 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 2 0 false]
private theorem ok799 : backed 7 g799 label799 right799 = true := by decide +kernel
theorem sym784 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part784.done (Solved 7 T B) :=
  (Book.pair 792 (Book.pair 788 (Book.pair 786 (Book.pair 785 (by_marks (by decide) h ok784) (by_marks (by decide) h ok785)) (Book.pair 787 (by_marks (by decide) h ok786) (by_marks (by decide) h ok787))) (Book.pair 790 (Book.pair 789 (by_marks (by decide) h ok788) (by_marks (by decide) h ok789)) (Book.pair 791 (by_marks (by decide) h ok790) (by_marks (by decide) h ok791)))) (Book.pair 796 (Book.pair 794 (Book.pair 793 (by_marks (by decide) h ok792) (by_marks (by decide) h ok793)) (Book.pair 795 (by_marks (by decide) h ok794) (by_marks (by decide) h ok795))) (Book.pair 798 (Book.pair 797 (by_marks (by decide) h ok796) (by_marks (by decide) h ok797)) (Book.pair 799 (by_marks (by decide) h ok798) (by_marks (by decide) h ok799)))))
private def label800 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right800 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok800 : backed 7 g800 label800 right800 = true := by decide +kernel
private def label801 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 2 0 true]
private def right801 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 2 0 true]
private theorem ok801 : backed 7 g801 label801 right801 = true := by decide +kernel
private def label802 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right802 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok802 : backed 7 g802 label802 right802 = true := by decide +kernel
private def label803 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 1 false]
private def right803 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok803 : backed 7 g803 label803 right803 = true := by decide +kernel
private def label804 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 1 false]
private def right804 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok804 : backed 7 g804 label804 right804 = true := by decide +kernel
private def label805 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 2 0 true,.aux 0 0 false]
private def right805 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false,.aux 0 0 true]
private theorem ok805 : backed 7 g805 label805 right805 = true := by decide +kernel
private def label806 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right806 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok806 : backed 7 g806 label806 right806 = true := by decide +kernel
private def label807 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true,.aux 0 0 false]
private def right807 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok807 : backed 7 g807 label807 right807 = true := by decide +kernel
private def label808 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true,.aux 2 0 true]
private def right808 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok808 : backed 7 g808 label808 right808 = true := by decide +kernel
private def label809 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right809 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok809 : backed 7 g809 label809 right809 = true := by decide +kernel
private def label810 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right810 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok810 : backed 7 g810 label810 right810 = true := by decide +kernel
private def label811 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true,.aux 2 0 true]
private def right811 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok811 : backed 7 g811 label811 right811 = true := by decide +kernel
private def label812 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right812 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok812 : backed 7 g812 label812 right812 = true := by decide +kernel
private def label813 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 2,.stem 0 0,.stem 0 1]
private def right813 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 2,.stem 0 0,.stem 0 1]
private theorem ok813 : backed 7 g813 label813 right813 = true := by decide +kernel
private def label814 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 2,.stem 0 0,.stem 0 1]
private def right814 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 2,.stem 0 0,.stem 0 1]
private theorem ok814 : backed 7 g814 label814 right814 = true := by decide +kernel
private def label815 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right815 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok815 : backed 7 g815 label815 right815 = true := by decide +kernel
theorem sym800 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part800.done (Solved 7 T B) :=
  (Book.pair 808 (Book.pair 804 (Book.pair 802 (Book.pair 801 (by_marks (by decide) h ok800) (by_marks (by decide) h ok801)) (Book.pair 803 (by_marks (by decide) h ok802) (by_marks (by decide) h ok803))) (Book.pair 806 (Book.pair 805 (by_marks (by decide) h ok804) (by_marks (by decide) h ok805)) (Book.pair 807 (by_marks (by decide) h ok806) (by_marks (by decide) h ok807)))) (Book.pair 812 (Book.pair 810 (Book.pair 809 (by_marks (by decide) h ok808) (by_marks (by decide) h ok809)) (Book.pair 811 (by_marks (by decide) h ok810) (by_marks (by decide) h ok811))) (Book.pair 814 (Book.pair 813 (by_marks (by decide) h ok812) (by_marks (by decide) h ok813)) (Book.pair 815 (by_marks (by decide) h ok814) (by_marks (by decide) h ok815)))))
private def label816 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 1 false]
private def right816 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok816 : backed 7 g816 label816 right816 = true := by decide +kernel
private def label817 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right817 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok817 : backed 7 g817 label817 right817 = true := by decide +kernel
private def label818 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 1 false]
private def right818 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok818 : backed 7 g818 label818 right818 = true := by decide +kernel
private def label819 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false]
private def right819 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true]
private theorem ok819 : backed 7 g819 label819 right819 = true := by decide +kernel
private def label820 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right820 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok820 : backed 7 g820 label820 right820 = true := by decide +kernel
private def label821 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 1 false]
private def right821 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true]
private theorem ok821 : backed 7 g821 label821 right821 = true := by decide +kernel
private def label822 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 true]
private def right822 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok822 : backed 7 g822 label822 right822 = true := by decide +kernel
private def label823 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 1 0 false]
private def right823 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok823 : backed 7 g823 label823 right823 = true := by decide +kernel
private def label824 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private def right824 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok824 : backed 7 g824 label824 right824 = true := by decide +kernel
private def label825 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false]
private def right825 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private theorem ok825 : backed 7 g825 label825 right825 = true := by decide +kernel
private def label826 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 true]
private def right826 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok826 : backed 7 g826 label826 right826 = true := by decide +kernel
private def label827 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 1 1 false]
private def right827 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok827 : backed 7 g827 label827 right827 = true := by decide +kernel
private def label828 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 1 false]
private def right828 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private theorem ok828 : backed 7 g828 label828 right828 = true := by decide +kernel
private def label829 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true]
private def right829 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok829 : backed 7 g829 label829 right829 = true := by decide +kernel
private def label830 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right830 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok830 : backed 7 g830 label830 right830 = true := by decide +kernel
private def label831 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 1 0 false]
private def right831 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok831 : backed 7 g831 label831 right831 = true := by decide +kernel
theorem sym816 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part816.done (Solved 7 T B) :=
  (Book.pair 824 (Book.pair 820 (Book.pair 818 (Book.pair 817 (by_marks (by decide) h ok816) (by_marks (by decide) h ok817)) (Book.pair 819 (by_marks (by decide) h ok818) (by_marks (by decide) h ok819))) (Book.pair 822 (Book.pair 821 (by_marks (by decide) h ok820) (by_marks (by decide) h ok821)) (Book.pair 823 (by_marks (by decide) h ok822) (by_marks (by decide) h ok823)))) (Book.pair 828 (Book.pair 826 (Book.pair 825 (by_marks (by decide) h ok824) (by_marks (by decide) h ok825)) (Book.pair 827 (by_marks (by decide) h ok826) (by_marks (by decide) h ok827))) (Book.pair 830 (Book.pair 829 (by_marks (by decide) h ok828) (by_marks (by decide) h ok829)) (Book.pair 831 (by_marks (by decide) h ok830) (by_marks (by decide) h ok831)))))
private def label832 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 1 1 false]
private def right832 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok832 : backed 7 g832 label832 right832 = true := by decide +kernel
private def label833 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 1 0 false]
private def right833 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok833 : backed 7 g833 label833 right833 = true := by decide +kernel
private def label834 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 true,.aux 1 1 false]
private def right834 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok834 : backed 7 g834 label834 right834 = true := by decide +kernel
private def label835 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 1 0 false]
private def right835 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 1 0 true]
private theorem ok835 : backed 7 g835 label835 right835 = true := by decide +kernel
private def label836 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right836 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok836 : backed 7 g836 label836 right836 = true := by decide +kernel
private def label837 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 1 0 false]
private def right837 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 1 0 false]
private theorem ok837 : backed 7 g837 label837 right837 = true := by decide +kernel
private def label838 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right838 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok838 : backed 7 g838 label838 right838 = true := by decide +kernel
private def label839 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 1 true]
private def right839 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok839 : backed 7 g839 label839 right839 = true := by decide +kernel
private def label840 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 1 true]
private def right840 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok840 : backed 7 g840 label840 right840 = true := by decide +kernel
private def label841 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 2 0 false]
private def right841 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 2 0 false]
private theorem ok841 : backed 7 g841 label841 right841 = true := by decide +kernel
private def label842 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 1 0 true]
private def right842 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 1 0 false]
private theorem ok842 : backed 7 g842 label842 right842 = true := by decide +kernel
private def label843 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 2 0 true,.aux 1 0 false]
private def right843 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false,.aux 1 0 true]
private theorem ok843 : backed 7 g843 label843 right843 = true := by decide +kernel
private def label844 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private def right844 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false,.aux 0 0 true]
private theorem ok844 : backed 7 g844 label844 right844 = true := by decide +kernel
private def label845 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false,.aux 1 0 false]
private def right845 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private theorem ok845 : backed 7 g845 label845 right845 = true := by decide +kernel
private def label846 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false,.aux 0 0 true]
private def right846 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok846 : backed 7 g846 label846 right846 = true := by decide +kernel
private def label847 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true,.aux 1 0 false]
private def right847 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true,.aux 1 0 false]
private theorem ok847 : backed 7 g847 label847 right847 = true := by decide +kernel
theorem sym832 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part832.done (Solved 7 T B) :=
  (Book.pair 840 (Book.pair 836 (Book.pair 834 (Book.pair 833 (by_marks (by decide) h ok832) (by_marks (by decide) h ok833)) (Book.pair 835 (by_marks (by decide) h ok834) (by_marks (by decide) h ok835))) (Book.pair 838 (Book.pair 837 (by_marks (by decide) h ok836) (by_marks (by decide) h ok837)) (Book.pair 839 (by_marks (by decide) h ok838) (by_marks (by decide) h ok839)))) (Book.pair 844 (Book.pair 842 (Book.pair 841 (by_marks (by decide) h ok840) (by_marks (by decide) h ok841)) (Book.pair 843 (by_marks (by decide) h ok842) (by_marks (by decide) h ok843))) (Book.pair 846 (Book.pair 845 (by_marks (by decide) h ok844) (by_marks (by decide) h ok845)) (Book.pair 847 (by_marks (by decide) h ok846) (by_marks (by decide) h ok847)))))
private def label848 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private def right848 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok848 : backed 7 g848 label848 right848 = true := by decide +kernel
private def label849 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false,.aux 1 0 false]
private def right849 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 1 0 false]
private theorem ok849 : backed 7 g849 label849 right849 = true := by decide +kernel
private def label850 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false,.aux 0 0 true]
private def right850 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok850 : backed 7 g850 label850 right850 = true := by decide +kernel
private def label851 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false,.aux 2 0 false]
private def right851 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 2 0 false]
private theorem ok851 : backed 7 g851 label851 right851 = true := by decide +kernel
private def label852 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right852 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok852 : backed 7 g852 label852 right852 = true := by decide +kernel
private def label853 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true,.aux 2 0 true]
private def right853 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok853 : backed 7 g853 label853 right853 = true := by decide +kernel
private def label854 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true,.aux 1 0 true]
private def right854 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true,.aux 1 0 false]
private theorem ok854 : backed 7 g854 label854 right854 = true := by decide +kernel
private def label855 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false,.aux 1 0 true]
private def right855 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 1 0 false]
private theorem ok855 : backed 7 g855 label855 right855 = true := by decide +kernel
private def label856 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right856 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok856 : backed 7 g856 label856 right856 = true := by decide +kernel
private def label857 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right857 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok857 : backed 7 g857 label857 right857 = true := by decide +kernel
private def label858 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 1 true]
private def right858 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok858 : backed 7 g858 label858 right858 = true := by decide +kernel
private def label859 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right859 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok859 : backed 7 g859 label859 right859 = true := by decide +kernel
private def label860 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 1 true]
private def right860 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok860 : backed 7 g860 label860 right860 = true := by decide +kernel
private def label861 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 1,.stem 0 0,.aux 1 1 false,.aux 1 1 false]
private def right861 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 1,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok861 : backed 7 g861 label861 right861 = true := by decide +kernel
private def label862 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 0 0 true]
private def right862 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 0 0 true]
private theorem ok862 : backed 7 g862 label862 right862 = true := by decide +kernel
private def label863 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false]
private def right863 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok863 : backed 7 g863 label863 right863 = true := by decide +kernel
theorem sym848 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part848.done (Solved 7 T B) :=
  (Book.pair 856 (Book.pair 852 (Book.pair 850 (Book.pair 849 (by_marks (by decide) h ok848) (by_marks (by decide) h ok849)) (Book.pair 851 (by_marks (by decide) h ok850) (by_marks (by decide) h ok851))) (Book.pair 854 (Book.pair 853 (by_marks (by decide) h ok852) (by_marks (by decide) h ok853)) (Book.pair 855 (by_marks (by decide) h ok854) (by_marks (by decide) h ok855)))) (Book.pair 860 (Book.pair 858 (Book.pair 857 (by_marks (by decide) h ok856) (by_marks (by decide) h ok857)) (Book.pair 859 (by_marks (by decide) h ok858) (by_marks (by decide) h ok859))) (Book.pair 862 (Book.pair 861 (by_marks (by decide) h ok860) (by_marks (by decide) h ok861)) (Book.pair 863 (by_marks (by decide) h ok862) (by_marks (by decide) h ok863)))))
private def label864 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right864 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok864 : backed 7 g864 label864 right864 = true := by decide +kernel
private def label865 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 1 false]
private def right865 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok865 : backed 7 g865 label865 right865 = true := by decide +kernel
private def label866 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 1 false]
private def right866 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private theorem ok866 : backed 7 g866 label866 right866 = true := by decide +kernel
private def label867 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false]
private def right867 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok867 : backed 7 g867 label867 right867 = true := by decide +kernel
private def label868 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right868 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok868 : backed 7 g868 label868 right868 = true := by decide +kernel
private def label869 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 1 false,.aux 1 1 false]
private def right869 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok869 : backed 7 g869 label869 right869 = true := by decide +kernel
private def label870 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false]
private def right870 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok870 : backed 7 g870 label870 right870 = true := by decide +kernel
private def label871 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right871 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok871 : backed 7 g871 label871 right871 = true := by decide +kernel
private def label872 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 1 false,.aux 1 1 false]
private def right872 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok872 : backed 7 g872 label872 right872 = true := by decide +kernel
private def label873 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 1,.aux 2 0 true,.aux 1 1 false,.aux 1 1 false]
private def right873 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 1,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok873 : backed 7 g873 label873 right873 = true := by decide +kernel
private def label874 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 false,.aux 1 0 false]
private def right874 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok874 : backed 7 g874 label874 right874 = true := by decide +kernel
private def label875 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 false,.aux 1 1 false]
private def right875 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok875 : backed 7 g875 label875 right875 = true := by decide +kernel
private def label876 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 false,.aux 1 0 false]
private def right876 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok876 : backed 7 g876 label876 right876 = true := by decide +kernel
private def label877 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 1 false,.aux 1 1 false]
private def right877 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok877 : backed 7 g877 label877 right877 = true := by decide +kernel
private def label878 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 false,.aux 2 0 true]
private def right878 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 2 0 false]
private theorem ok878 : backed 7 g878 label878 right878 = true := by decide +kernel
private def label879 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 false,.aux 1 0 false]
private def right879 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok879 : backed 7 g879 label879 right879 = true := by decide +kernel
theorem sym864 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part864.done (Solved 7 T B) :=
  (Book.pair 872 (Book.pair 868 (Book.pair 866 (Book.pair 865 (by_marks (by decide) h ok864) (by_marks (by decide) h ok865)) (Book.pair 867 (by_marks (by decide) h ok866) (by_marks (by decide) h ok867))) (Book.pair 870 (Book.pair 869 (by_marks (by decide) h ok868) (by_marks (by decide) h ok869)) (Book.pair 871 (by_marks (by decide) h ok870) (by_marks (by decide) h ok871)))) (Book.pair 876 (Book.pair 874 (Book.pair 873 (by_marks (by decide) h ok872) (by_marks (by decide) h ok873)) (Book.pair 875 (by_marks (by decide) h ok874) (by_marks (by decide) h ok875))) (Book.pair 878 (Book.pair 877 (by_marks (by decide) h ok876) (by_marks (by decide) h ok877)) (Book.pair 879 (by_marks (by decide) h ok878) (by_marks (by decide) h ok879)))))
private def label880 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 1 false,.aux 2 0 true]
private def right880 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 2 0 false]
private theorem ok880 : backed 7 g880 label880 right880 = true := by decide +kernel
private def label881 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 1 false,.aux 1 1 false]
private def right881 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok881 : backed 7 g881 label881 right881 = true := by decide +kernel
private def label882 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 1 0 false,.aux 0 0 true]
private def right882 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 1 0 true,.aux 0 0 true]
private theorem ok882 : backed 7 g882 label882 right882 = true := by decide +kernel
private def label883 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 1 0 false,.aux 1 0 false]
private def right883 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok883 : backed 7 g883 label883 right883 = true := by decide +kernel
private def label884 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right884 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok884 : backed 7 g884 label884 right884 = true := by decide +kernel
private def label885 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false,.aux 0 0 true]
private def right885 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false,.aux 0 0 true]
private theorem ok885 : backed 7 g885 label885 right885 = true := by decide +kernel
private def label886 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right886 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok886 : backed 7 g886 label886 right886 = true := by decide +kernel
private def label887 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 1 0 false,.aux 1 0 false]
private def right887 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok887 : backed 7 g887 label887 right887 = true := by decide +kernel
private def label888 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right888 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok888 : backed 7 g888 label888 right888 = true := by decide +kernel
private def label889 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right889 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok889 : backed 7 g889 label889 right889 = true := by decide +kernel
private def label890 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 1 0 false,.aux 2 0 false]
private def right890 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 1 0 true,.aux 2 0 false]
private theorem ok890 : backed 7 g890 label890 right890 = true := by decide +kernel
private def label891 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 0 0 true,.aux 2 0 false]
private def right891 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 2 0 false]
private theorem ok891 : backed 7 g891 label891 right891 = true := by decide +kernel
private def label892 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 1 0 false,.aux 1 0 false]
private def right892 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok892 : backed 7 g892 label892 right892 = true := by decide +kernel
private def label893 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right893 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok893 : backed 7 g893 label893 right893 = true := by decide +kernel
private def label894 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private def right894 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 1 0 false]
private theorem ok894 : backed 7 g894 label894 right894 = true := by decide +kernel
private def label895 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right895 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok895 : backed 7 g895 label895 right895 = true := by decide +kernel
theorem sym880 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part880.done (Solved 7 T B) :=
  (Book.pair 888 (Book.pair 884 (Book.pair 882 (Book.pair 881 (by_marks (by decide) h ok880) (by_marks (by decide) h ok881)) (Book.pair 883 (by_marks (by decide) h ok882) (by_marks (by decide) h ok883))) (Book.pair 886 (Book.pair 885 (by_marks (by decide) h ok884) (by_marks (by decide) h ok885)) (Book.pair 887 (by_marks (by decide) h ok886) (by_marks (by decide) h ok887)))) (Book.pair 892 (Book.pair 890 (Book.pair 889 (by_marks (by decide) h ok888) (by_marks (by decide) h ok889)) (Book.pair 891 (by_marks (by decide) h ok890) (by_marks (by decide) h ok891))) (Book.pair 894 (Book.pair 893 (by_marks (by decide) h ok892) (by_marks (by decide) h ok893)) (Book.pair 895 (by_marks (by decide) h ok894) (by_marks (by decide) h ok895)))))
private def label896 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 2,.stem 0 0,.stem 0 1]
private def right896 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 2,.stem 0 0,.stem 0 1]
private theorem ok896 : backed 7 g896 label896 right896 = true := by decide +kernel
private def label897 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right897 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok897 : backed 7 g897 label897 right897 = true := by decide +kernel
private def label898 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 1,.stem 0 0,.aux 0 1 false]
private def right898 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok898 : backed 7 g898 label898 right898 = true := by decide +kernel
private def label899 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right899 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok899 : backed 7 g899 label899 right899 = true := by decide +kernel
private def label900 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right900 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok900 : backed 7 g900 label900 right900 = true := by decide +kernel
private def label901 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 2,.stem 0 0,.stem 0 1]
private def right901 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 2,.stem 0 0,.stem 0 1]
private theorem ok901 : backed 7 g901 label901 right901 = true := by decide +kernel
private def label902 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 2,.stem 0 0,.stem 0 1]
private def right902 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 2,.stem 0 0,.stem 0 1]
private theorem ok902 : backed 7 g902 label902 right902 = true := by decide +kernel
private def label903 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right903 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok903 : backed 7 g903 label903 right903 = true := by decide +kernel
private def label904 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 1 false]
private def right904 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok904 : backed 7 g904 label904 right904 = true := by decide +kernel
private def label905 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right905 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok905 : backed 7 g905 label905 right905 = true := by decide +kernel
private def label906 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 1,.stem 0 0,.aux 0 1 false]
private def right906 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok906 : backed 7 g906 label906 right906 = true := by decide +kernel
private def label907 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right907 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok907 : backed 7 g907 label907 right907 = true := by decide +kernel
private def label908 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right908 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok908 : backed 7 g908 label908 right908 = true := by decide +kernel
private def label909 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right909 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok909 : backed 7 g909 label909 right909 = true := by decide +kernel
private def label910 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right910 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok910 : backed 7 g910 label910 right910 = true := by decide +kernel
private def label911 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 2,.stem 0 0,.stem 0 1]
private def right911 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 2,.stem 0 0,.stem 0 1]
private theorem ok911 : backed 7 g911 label911 right911 = true := by decide +kernel
theorem sym896 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part896.done (Solved 7 T B) :=
  (Book.pair 904 (Book.pair 900 (Book.pair 898 (Book.pair 897 (by_marks (by decide) h ok896) (by_marks (by decide) h ok897)) (Book.pair 899 (by_marks (by decide) h ok898) (by_marks (by decide) h ok899))) (Book.pair 902 (Book.pair 901 (by_marks (by decide) h ok900) (by_marks (by decide) h ok901)) (Book.pair 903 (by_marks (by decide) h ok902) (by_marks (by decide) h ok903)))) (Book.pair 908 (Book.pair 906 (Book.pair 905 (by_marks (by decide) h ok904) (by_marks (by decide) h ok905)) (Book.pair 907 (by_marks (by decide) h ok906) (by_marks (by decide) h ok907))) (Book.pair 910 (Book.pair 909 (by_marks (by decide) h ok908) (by_marks (by decide) h ok909)) (Book.pair 911 (by_marks (by decide) h ok910) (by_marks (by decide) h ok911)))))
private def label912 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 2,.stem 0 0,.stem 0 1]
private def right912 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 2,.stem 0 0,.stem 0 1]
private theorem ok912 : backed 7 g912 label912 right912 = true := by decide +kernel
private def label913 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right913 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok913 : backed 7 g913 label913 right913 = true := by decide +kernel
private def label914 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 1 false]
private def right914 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok914 : backed 7 g914 label914 right914 = true := by decide +kernel
private def label915 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right915 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok915 : backed 7 g915 label915 right915 = true := by decide +kernel
private def label916 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 1 false]
private def right916 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok916 : backed 7 g916 label916 right916 = true := by decide +kernel
private def label917 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 1,.stem 0 0,.aux 1 2 false]
private def right917 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 1,.stem 0 0,.aux 1 0 true]
private theorem ok917 : backed 7 g917 label917 right917 = true := by decide +kernel
private def label918 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right918 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok918 : backed 7 g918 label918 right918 = true := by decide +kernel
private def label919 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 1,.stem 0 0,.aux 1 1 false]
private def right919 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 1,.stem 0 0,.aux 1 0 true]
private theorem ok919 : backed 7 g919 label919 right919 = true := by decide +kernel
private def label920 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 1,.stem 0 0,.aux 0 1 true]
private def right920 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok920 : backed 7 g920 label920 right920 = true := by decide +kernel
private def label921 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false]
private def right921 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true]
private theorem ok921 : backed 7 g921 label921 right921 = true := by decide +kernel
private def label922 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 0,.aux 0 0 false,.aux 1 2 false]
private def right922 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private theorem ok922 : backed 7 g922 label922 right922 = true := by decide +kernel
private def label923 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 false,.aux 0 0 true]
private def right923 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok923 : backed 7 g923 label923 right923 = true := by decide +kernel
private def label924 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 false,.aux 1 1 false]
private def right924 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private theorem ok924 : backed 7 g924 label924 right924 = true := by decide +kernel
private def label925 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false]
private def right925 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private theorem ok925 : backed 7 g925 label925 right925 = true := by decide +kernel
private def label926 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right926 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok926 : backed 7 g926 label926 right926 = true := by decide +kernel
private def label927 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 1 0 false]
private def right927 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 1 0 false]
private theorem ok927 : backed 7 g927 label927 right927 = true := by decide +kernel
theorem sym912 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part912.done (Solved 7 T B) :=
  (Book.pair 920 (Book.pair 916 (Book.pair 914 (Book.pair 913 (by_marks (by decide) h ok912) (by_marks (by decide) h ok913)) (Book.pair 915 (by_marks (by decide) h ok914) (by_marks (by decide) h ok915))) (Book.pair 918 (Book.pair 917 (by_marks (by decide) h ok916) (by_marks (by decide) h ok917)) (Book.pair 919 (by_marks (by decide) h ok918) (by_marks (by decide) h ok919)))) (Book.pair 924 (Book.pair 922 (Book.pair 921 (by_marks (by decide) h ok920) (by_marks (by decide) h ok921)) (Book.pair 923 (by_marks (by decide) h ok922) (by_marks (by decide) h ok923))) (Book.pair 926 (Book.pair 925 (by_marks (by decide) h ok924) (by_marks (by decide) h ok925)) (Book.pair 927 (by_marks (by decide) h ok926) (by_marks (by decide) h ok927)))))
private def label928 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right928 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok928 : backed 7 g928 label928 right928 = true := by decide +kernel
private def label929 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 1 1 false]
private def right929 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 1 0 false]
private theorem ok929 : backed 7 g929 label929 right929 = true := by decide +kernel
private def label930 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 1 true]
private def right930 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok930 : backed 7 g930 label930 right930 = true := by decide +kernel
private def label931 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 1,.stem 0 0,.aux 1 0 false]
private def right931 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 1 0 false]
private theorem ok931 : backed 7 g931 label931 right931 = true := by decide +kernel
private def label932 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right932 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok932 : backed 7 g932 label932 right932 = true := by decide +kernel
private def label933 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 1,.stem 0 0,.aux 1 1 false]
private def right933 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 1 0 false]
private theorem ok933 : backed 7 g933 label933 right933 = true := by decide +kernel
private def label934 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 1,.stem 0 0,.aux 0 1 true]
private def right934 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok934 : backed 7 g934 label934 right934 = true := by decide +kernel
private def label935 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 1 0 true]
private def right935 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 1 0 false]
private theorem ok935 : backed 7 g935 label935 right935 = true := by decide +kernel
private def label936 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 1,.stem 0 0,.aux 1 1 true]
private def right936 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 1 0 false]
private theorem ok936 : backed 7 g936 label936 right936 = true := by decide +kernel
private def label937 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false,.aux 1 0 false]
private def right937 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 1 0 false]
private theorem ok937 : backed 7 g937 label937 right937 = true := by decide +kernel
private def label938 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false,.aux 0 0 true]
private def right938 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok938 : backed 7 g938 label938 right938 = true := by decide +kernel
private def label939 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false,.aux 1 1 false]
private def right939 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 1 0 false]
private theorem ok939 : backed 7 g939 label939 right939 = true := by decide +kernel
private def label940 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 0 0 false,.aux 1 0 false]
private def right940 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 1 0 false]
private theorem ok940 : backed 7 g940 label940 right940 = true := by decide +kernel
private def label941 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 0 0 false,.aux 0 0 true]
private def right941 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok941 : backed 7 g941 label941 right941 = true := by decide +kernel
private def label942 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 0 0 false,.aux 1 1 false]
private def right942 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 1 0 false]
private theorem ok942 : backed 7 g942 label942 right942 = true := by decide +kernel
private def label943 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false,.aux 1 0 true]
private def right943 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 1 0 false]
private theorem ok943 : backed 7 g943 label943 right943 = true := by decide +kernel
theorem sym928 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part928.done (Solved 7 T B) :=
  (Book.pair 936 (Book.pair 932 (Book.pair 930 (Book.pair 929 (by_marks (by decide) h ok928) (by_marks (by decide) h ok929)) (Book.pair 931 (by_marks (by decide) h ok930) (by_marks (by decide) h ok931))) (Book.pair 934 (Book.pair 933 (by_marks (by decide) h ok932) (by_marks (by decide) h ok933)) (Book.pair 935 (by_marks (by decide) h ok934) (by_marks (by decide) h ok935)))) (Book.pair 940 (Book.pair 938 (Book.pair 937 (by_marks (by decide) h ok936) (by_marks (by decide) h ok937)) (Book.pair 939 (by_marks (by decide) h ok938) (by_marks (by decide) h ok939))) (Book.pair 942 (Book.pair 941 (by_marks (by decide) h ok940) (by_marks (by decide) h ok941)) (Book.pair 943 (by_marks (by decide) h ok942) (by_marks (by decide) h ok943)))))
private def label944 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right944 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok944 : backed 7 g944 label944 right944 = true := by decide +kernel
private def label945 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right945 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok945 : backed 7 g945 label945 right945 = true := by decide +kernel
private def label946 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 0 0 false,.aux 1 1 true]
private def right946 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 1 0 false]
private theorem ok946 : backed 7 g946 label946 right946 = true := by decide +kernel
private def label947 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right947 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok947 : backed 7 g947 label947 right947 = true := by decide +kernel
private def label948 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 1 true]
private def right948 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok948 : backed 7 g948 label948 right948 = true := by decide +kernel
private def label949 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right949 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok949 : backed 7 g949 label949 right949 = true := by decide +kernel
private def label950 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 1,.stem 0 0,.aux 0 1 true]
private def right950 : List Mark := [.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok950 : backed 7 g950 label950 right950 = true := by decide +kernel
private def label951 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 0,.aux 0 0 true,.aux 1 2 false]
private def right951 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private theorem ok951 : backed 7 g951 label951 right951 = true := by decide +kernel
private def label952 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 2,.stem 0 0,.aux 1 2 false,.aux 1 2 false]
private def right952 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 2,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok952 : backed 7 g952 label952 right952 = true := by decide +kernel
private def label953 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 0,.aux 1 2 false,.aux 1 2 false]
private def right953 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok953 : backed 7 g953 label953 right953 = true := by decide +kernel
private def label954 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right954 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok954 : backed 7 g954 label954 right954 = true := by decide +kernel
private def label955 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 1 0 false,.aux 1 2 false]
private def right955 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok955 : backed 7 g955 label955 right955 = true := by decide +kernel
private def label956 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 true,.aux 1 1 false]
private def right956 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private theorem ok956 : backed 7 g956 label956 right956 = true := by decide +kernel
private def label957 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right957 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok957 : backed 7 g957 label957 right957 = true := by decide +kernel
private def label958 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 1 2 false,.aux 1 1 false]
private def right958 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok958 : backed 7 g958 label958 right958 = true := by decide +kernel
private def label959 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 1 1 false,.aux 1 1 false]
private def right959 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok959 : backed 7 g959 label959 right959 = true := by decide +kernel
theorem sym944 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part944.done (Solved 7 T B) :=
  (Book.pair 952 (Book.pair 948 (Book.pair 946 (Book.pair 945 (by_marks (by decide) h ok944) (by_marks (by decide) h ok945)) (Book.pair 947 (by_marks (by decide) h ok946) (by_marks (by decide) h ok947))) (Book.pair 950 (Book.pair 949 (by_marks (by decide) h ok948) (by_marks (by decide) h ok949)) (Book.pair 951 (by_marks (by decide) h ok950) (by_marks (by decide) h ok951)))) (Book.pair 956 (Book.pair 954 (Book.pair 953 (by_marks (by decide) h ok952) (by_marks (by decide) h ok953)) (Book.pair 955 (by_marks (by decide) h ok954) (by_marks (by decide) h ok955))) (Book.pair 958 (Book.pair 957 (by_marks (by decide) h ok956) (by_marks (by decide) h ok957)) (Book.pair 959 (by_marks (by decide) h ok958) (by_marks (by decide) h ok959)))))

end MelissenBridge.Graphs.C7
