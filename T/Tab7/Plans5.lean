import T.Bills
import T.Tab7.Book

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C7
open Malfatti Coding Coding.Tab7
open MelissenBridge.Model MelissenBridge.Further
private def label960 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 0 0 true]
private def right960 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 0 0 true]
private theorem ok960 : backed 7 g960 label960 right960 = true := by decide +kernel
private def label961 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false]
private def right961 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok961 : backed 7 g961 label961 right961 = true := by decide +kernel
private def label962 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 1 false]
private def right962 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok962 : backed 7 g962 label962 right962 = true := by decide +kernel
private def label963 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false]
private def right963 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok963 : backed 7 g963 label963 right963 = true := by decide +kernel
private def label964 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 1 false,.aux 1 1 false]
private def right964 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok964 : backed 7 g964 label964 right964 = true := by decide +kernel
private def label965 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 0,.aux 1 2 false,.aux 1 2 false]
private def right965 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok965 : backed 7 g965 label965 right965 = true := by decide +kernel
private def label966 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right966 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok966 : backed 7 g966 label966 right966 = true := by decide +kernel
private def label967 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 1 1 false,.aux 1 1 false]
private def right967 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok967 : backed 7 g967 label967 right967 = true := by decide +kernel
private def label968 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false]
private def right968 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok968 : backed 7 g968 label968 right968 = true := by decide +kernel
private def label969 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false,.aux 0 0 true]
private def right969 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false,.aux 0 0 true]
private theorem ok969 : backed 7 g969 label969 right969 = true := by decide +kernel
private def label970 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right970 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok970 : backed 7 g970 label970 right970 = true := by decide +kernel
private def label971 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 1 1 false]
private def right971 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 1 0 false]
private theorem ok971 : backed 7 g971 label971 right971 = true := by decide +kernel
private def label972 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right972 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok972 : backed 7 g972 label972 right972 = true := by decide +kernel
private def label973 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 1 0 false,.aux 0 0 true]
private def right973 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false,.aux 0 0 true]
private theorem ok973 : backed 7 g973 label973 right973 = true := by decide +kernel
private def label974 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right974 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok974 : backed 7 g974 label974 right974 = true := by decide +kernel
private def label975 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 0 0 true,.aux 1 1 false]
private def right975 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 1 0 false]
private theorem ok975 : backed 7 g975 label975 right975 = true := by decide +kernel
theorem sym960 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part960.done (Solved 7 T B) :=
  (Book.pair 968 (Book.pair 964 (Book.pair 962 (Book.pair 961 (by_marks (by decide) h ok960) (by_marks (by decide) h ok961)) (Book.pair 963 (by_marks (by decide) h ok962) (by_marks (by decide) h ok963))) (Book.pair 966 (Book.pair 965 (by_marks (by decide) h ok964) (by_marks (by decide) h ok965)) (Book.pair 967 (by_marks (by decide) h ok966) (by_marks (by decide) h ok967)))) (Book.pair 972 (Book.pair 970 (Book.pair 969 (by_marks (by decide) h ok968) (by_marks (by decide) h ok969)) (Book.pair 971 (by_marks (by decide) h ok970) (by_marks (by decide) h ok971))) (Book.pair 974 (Book.pair 973 (by_marks (by decide) h ok972) (by_marks (by decide) h ok973)) (Book.pair 975 (by_marks (by decide) h ok974) (by_marks (by decide) h ok975)))))
private def label976 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right976 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok976 : backed 7 g976 label976 right976 = true := by decide +kernel
private def label977 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private def right977 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 1 0 false]
private theorem ok977 : backed 7 g977 label977 right977 = true := by decide +kernel
private def label978 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right978 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok978 : backed 7 g978 label978 right978 = true := by decide +kernel
private def label979 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right979 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok979 : backed 7 g979 label979 right979 = true := by decide +kernel
private def label980 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 0 0 true,.aux 1 1 true]
private def right980 : List Mark := [.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true,.aux 1 0 false]
private theorem ok980 : backed 7 g980 label980 right980 = true := by decide +kernel
private def label981 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1]
private def right981 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1]
private theorem ok981 : backed 7 g981 label981 right981 = true := by decide +kernel
private def label982 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false]
private def right982 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true]
private theorem ok982 : backed 7 g982 label982 right982 = true := by decide +kernel
private def label983 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 0 true]
private def right983 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 0 true]
private theorem ok983 : backed 7 g983 label983 right983 = true := by decide +kernel
private def label984 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 1 true]
private def right984 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 0 true]
private theorem ok984 : backed 7 g984 label984 right984 = true := by decide +kernel
private def label985 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false]
private def right985 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true]
private theorem ok985 : backed 7 g985 label985 right985 = true := by decide +kernel
private def label986 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right986 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok986 : backed 7 g986 label986 right986 = true := by decide +kernel
private def label987 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 0 1,.stem 0 0,.aux 2 1 true,.aux 2 1 true]
private def right987 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok987 : backed 7 g987 label987 right987 = true := by decide +kernel
private def label988 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false]
private def right988 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok988 : backed 7 g988 label988 right988 = true := by decide +kernel
private def label989 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 false]
private def right989 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok989 : backed 7 g989 label989 right989 = true := by decide +kernel
private def label990 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 true]
private def right990 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok990 : backed 7 g990 label990 right990 = true := by decide +kernel
private def label991 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right991 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok991 : backed 7 g991 label991 right991 = true := by decide +kernel
theorem sym976 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part976.done (Solved 7 T B) :=
  (Book.pair 984 (Book.pair 980 (Book.pair 978 (Book.pair 977 (by_marks (by decide) h ok976) (by_marks (by decide) h ok977)) (Book.pair 979 (by_marks (by decide) h ok978) (by_marks (by decide) h ok979))) (Book.pair 982 (Book.pair 981 (by_marks (by decide) h ok980) (by_marks (by decide) h ok981)) (Book.pair 983 (by_marks (by decide) h ok982) (by_marks (by decide) h ok983)))) (Book.pair 988 (Book.pair 986 (Book.pair 985 (by_marks (by decide) h ok984) (by_marks (by decide) h ok985)) (Book.pair 987 (by_marks (by decide) h ok986) (by_marks (by decide) h ok987))) (Book.pair 990 (Book.pair 989 (by_marks (by decide) h ok988) (by_marks (by decide) h ok989)) (Book.pair 991 (by_marks (by decide) h ok990) (by_marks (by decide) h ok991)))))
private def label992 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 1 true]
private def right992 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok992 : backed 7 g992 label992 right992 = true := by decide +kernel
private def label993 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 2 1 true]
private def right993 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 2 0 true]
private theorem ok993 : backed 7 g993 label993 right993 = true := by decide +kernel
private def label994 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 1 false]
private def right994 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok994 : backed 7 g994 label994 right994 = true := by decide +kernel
private def label995 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 false]
private def right995 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok995 : backed 7 g995 label995 right995 = true := by decide +kernel
private def label996 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 true]
private def right996 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok996 : backed 7 g996 label996 right996 = true := by decide +kernel
private def label997 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right997 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok997 : backed 7 g997 label997 right997 = true := by decide +kernel
private def label998 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 1 true,.aux 0 1 false]
private def right998 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok998 : backed 7 g998 label998 right998 = true := by decide +kernel
private def label999 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 1 true,.aux 2 1 true]
private def right999 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok999 : backed 7 g999 label999 right999 = true := by decide +kernel
private def label1000 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false]
private def right1000 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1000 : backed 7 g1000 label1000 right1000 = true := by decide +kernel
private def label1001 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 0 0,.aux 0 0 false,.aux 2 1 true,.aux 2 1 true]
private def right1001 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 0 0,.aux 0 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok1001 : backed 7 g1001 label1001 right1001 = true := by decide +kernel
private def label1002 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 false,.aux 0 0 false]
private def right1002 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1002 : backed 7 g1002 label1002 right1002 = true := by decide +kernel
private def label1003 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 2 0 true,.aux 2 0 true]
private def right1003 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok1003 : backed 7 g1003 label1003 right1003 = true := by decide +kernel
private def label1004 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 false,.aux 2 1 true]
private def right1004 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 2 0 false]
private theorem ok1004 : backed 7 g1004 label1004 right1004 = true := by decide +kernel
private def label1005 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 2 1 true,.aux 0 0 false]
private def right1005 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 2 0 true,.aux 0 0 false]
private theorem ok1005 : backed 7 g1005 label1005 right1005 = true := by decide +kernel
private def label1006 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 false,.aux 0 0 false]
private def right1006 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1006 : backed 7 g1006 label1006 right1006 = true := by decide +kernel
private def label1007 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 2 0 true,.aux 2 0 true]
private def right1007 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok1007 : backed 7 g1007 label1007 right1007 = true := by decide +kernel
theorem sym992 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part992.done (Solved 7 T B) :=
  (Book.pair 1000 (Book.pair 996 (Book.pair 994 (Book.pair 993 (by_marks (by decide) h ok992) (by_marks (by decide) h ok993)) (Book.pair 995 (by_marks (by decide) h ok994) (by_marks (by decide) h ok995))) (Book.pair 998 (Book.pair 997 (by_marks (by decide) h ok996) (by_marks (by decide) h ok997)) (Book.pair 999 (by_marks (by decide) h ok998) (by_marks (by decide) h ok999)))) (Book.pair 1004 (Book.pair 1002 (Book.pair 1001 (by_marks (by decide) h ok1000) (by_marks (by decide) h ok1001)) (Book.pair 1003 (by_marks (by decide) h ok1002) (by_marks (by decide) h ok1003))) (Book.pair 1006 (Book.pair 1005 (by_marks (by decide) h ok1004) (by_marks (by decide) h ok1005)) (Book.pair 1007 (by_marks (by decide) h ok1006) (by_marks (by decide) h ok1007)))))
private def label1008 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 2 1 true,.aux 2 1 true]
private def right1008 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok1008 : backed 7 g1008 label1008 right1008 = true := by decide +kernel
private def label1009 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 1 true,.aux 0 0 false,.aux 0 0 false]
private def right1009 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1009 : backed 7 g1009 label1009 right1009 = true := by decide +kernel
private def label1010 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 true]
private def right1010 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true]
private theorem ok1010 : backed 7 g1010 label1010 right1010 = true := by decide +kernel
private def label1011 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 true]
private def right1011 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true]
private theorem ok1011 : backed 7 g1011 label1011 right1011 = true := by decide +kernel
private def label1012 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right1012 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok1012 : backed 7 g1012 label1012 right1012 = true := by decide +kernel
private def label1013 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private def right1013 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok1013 : backed 7 g1013 label1013 right1013 = true := by decide +kernel
private def label1014 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 true]
private def right1014 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1014 : backed 7 g1014 label1014 right1014 = true := by decide +kernel
private def label1015 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 1 true]
private def right1015 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok1015 : backed 7 g1015 label1015 right1015 = true := by decide +kernel
private def label1016 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 true]
private def right1016 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1016 : backed 7 g1016 label1016 right1016 = true := by decide +kernel
private def label1017 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 1 true,.aux 0 0 true]
private def right1017 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok1017 : backed 7 g1017 label1017 right1017 = true := by decide +kernel
private def label1018 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 0 true]
private def right1018 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1018 : backed 7 g1018 label1018 right1018 = true := by decide +kernel
private def label1019 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 1 true,.aux 0 1 true]
private def right1019 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok1019 : backed 7 g1019 label1019 right1019 = true := by decide +kernel
private def label1020 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 true]
private def right1020 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1020 : backed 7 g1020 label1020 right1020 = true := by decide +kernel
private def label1021 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 true]
private def right1021 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok1021 : backed 7 g1021 label1021 right1021 = true := by decide +kernel
private def label1022 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1022 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1022 : backed 7 g1022 label1022 right1022 = true := by decide +kernel
private def label1023 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 1 true,.aux 2 1 true]
private def right1023 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok1023 : backed 7 g1023 label1023 right1023 = true := by decide +kernel
theorem sym1008 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1008.done (Solved 7 T B) :=
  (Book.pair 1016 (Book.pair 1012 (Book.pair 1010 (Book.pair 1009 (by_marks (by decide) h ok1008) (by_marks (by decide) h ok1009)) (Book.pair 1011 (by_marks (by decide) h ok1010) (by_marks (by decide) h ok1011))) (Book.pair 1014 (Book.pair 1013 (by_marks (by decide) h ok1012) (by_marks (by decide) h ok1013)) (Book.pair 1015 (by_marks (by decide) h ok1014) (by_marks (by decide) h ok1015)))) (Book.pair 1020 (Book.pair 1018 (Book.pair 1017 (by_marks (by decide) h ok1016) (by_marks (by decide) h ok1017)) (Book.pair 1019 (by_marks (by decide) h ok1018) (by_marks (by decide) h ok1019))) (Book.pair 1022 (Book.pair 1021 (by_marks (by decide) h ok1020) (by_marks (by decide) h ok1021)) (Book.pair 1023 (by_marks (by decide) h ok1022) (by_marks (by decide) h ok1023)))))
private def label1024 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false]
private def right1024 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1024 : backed 7 g1024 label1024 right1024 = true := by decide +kernel
private def label1025 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 0 0,.aux 2 1 true,.aux 2 1 true,.aux 0 0 true]
private def right1025 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false,.aux 0 0 true]
private theorem ok1025 : backed 7 g1025 label1025 right1025 = true := by decide +kernel
private def label1026 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 false,.aux 0 0 true]
private def right1026 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1026 : backed 7 g1026 label1026 right1026 = true := by decide +kernel
private def label1027 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 0 0 true]
private def right1027 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false,.aux 0 0 true]
private theorem ok1027 : backed 7 g1027 label1027 right1027 = true := by decide +kernel
private def label1028 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 1 true,.aux 0 0 true]
private def right1028 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false,.aux 0 0 true]
private theorem ok1028 : backed 7 g1028 label1028 right1028 = true := by decide +kernel
private def label1029 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 2 1 true,.aux 0 0 true]
private def right1029 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 2 0 true,.aux 0 0 false]
private theorem ok1029 : backed 7 g1029 label1029 right1029 = true := by decide +kernel
private def label1030 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 0 0 true]
private def right1030 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false,.aux 0 0 true]
private theorem ok1030 : backed 7 g1030 label1030 right1030 = true := by decide +kernel
private def label1031 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 1 true,.aux 2 1 true,.aux 0 0 true]
private def right1031 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false,.aux 0 0 true]
private theorem ok1031 : backed 7 g1031 label1031 right1031 = true := by decide +kernel
private def label1032 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 false,.aux 0 0 false]
private def right1032 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1032 : backed 7 g1032 label1032 right1032 = true := by decide +kernel
private def label1033 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 2 0 true,.aux 2 0 true]
private def right1033 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok1033 : backed 7 g1033 label1033 right1033 = true := by decide +kernel
private def label1034 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 2 1 true,.aux 2 1 true]
private def right1034 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok1034 : backed 7 g1034 label1034 right1034 = true := by decide +kernel
private def label1035 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 1 true,.aux 0 0 false,.aux 0 0 false]
private def right1035 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1035 : backed 7 g1035 label1035 right1035 = true := by decide +kernel
private def label1036 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true]
private def right1036 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1036 : backed 7 g1036 label1036 right1036 = true := by decide +kernel
private def label1037 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1037 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1037 : backed 7 g1037 label1037 right1037 = true := by decide +kernel
private def label1038 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 1 true]
private def right1038 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1038 : backed 7 g1038 label1038 right1038 = true := by decide +kernel
private def label1039 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1039 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1039 : backed 7 g1039 label1039 right1039 = true := by decide +kernel
theorem sym1024 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1024.done (Solved 7 T B) :=
  (Book.pair 1032 (Book.pair 1028 (Book.pair 1026 (Book.pair 1025 (by_marks (by decide) h ok1024) (by_marks (by decide) h ok1025)) (Book.pair 1027 (by_marks (by decide) h ok1026) (by_marks (by decide) h ok1027))) (Book.pair 1030 (Book.pair 1029 (by_marks (by decide) h ok1028) (by_marks (by decide) h ok1029)) (Book.pair 1031 (by_marks (by decide) h ok1030) (by_marks (by decide) h ok1031)))) (Book.pair 1036 (Book.pair 1034 (Book.pair 1033 (by_marks (by decide) h ok1032) (by_marks (by decide) h ok1033)) (Book.pair 1035 (by_marks (by decide) h ok1034) (by_marks (by decide) h ok1035))) (Book.pair 1038 (Book.pair 1037 (by_marks (by decide) h ok1036) (by_marks (by decide) h ok1037)) (Book.pair 1039 (by_marks (by decide) h ok1038) (by_marks (by decide) h ok1039)))))
private def label1040 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true]
private def right1040 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1040 : backed 7 g1040 label1040 right1040 = true := by decide +kernel
private def label1041 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1041 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1041 : backed 7 g1041 label1041 right1041 = true := by decide +kernel
private def label1042 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true]
private def right1042 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1042 : backed 7 g1042 label1042 right1042 = true := by decide +kernel
private def label1043 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 true]
private def right1043 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1043 : backed 7 g1043 label1043 right1043 = true := by decide +kernel
private def label1044 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 true]
private def right1044 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1044 : backed 7 g1044 label1044 right1044 = true := by decide +kernel
private def label1045 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 1 true,.aux 0 0 true,.aux 0 0 true]
private def right1045 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1045 : backed 7 g1045 label1045 right1045 = true := by decide +kernel
private def label1046 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 1 true,.aux 0 0 true,.aux 0 0 true]
private def right1046 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1046 : backed 7 g1046 label1046 right1046 = true := by decide +kernel
private def label1047 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 2 0 true]
private def right1047 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 2 0 false]
private theorem ok1047 : backed 7 g1047 label1047 right1047 = true := by decide +kernel
private def label1048 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 true]
private def right1048 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1048 : backed 7 g1048 label1048 right1048 = true := by decide +kernel
private def label1049 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 1 true,.aux 0 0 true,.aux 0 0 true]
private def right1049 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1049 : backed 7 g1049 label1049 right1049 = true := by decide +kernel
private def label1050 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 1 true,.aux 0 0 true,.aux 2 1 true]
private def right1050 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 2 0 false]
private theorem ok1050 : backed 7 g1050 label1050 right1050 = true := by decide +kernel
private def label1051 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1]
private def right1051 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1]
private theorem ok1051 : backed 7 g1051 label1051 right1051 = true := by decide +kernel
private def label1052 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false]
private def right1052 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true]
private theorem ok1052 : backed 7 g1052 label1052 right1052 = true := by decide +kernel
private def label1053 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 0 true]
private def right1053 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 0 true]
private theorem ok1053 : backed 7 g1053 label1053 right1053 = true := by decide +kernel
private def label1054 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false]
private def right1054 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true]
private theorem ok1054 : backed 7 g1054 label1054 right1054 = true := by decide +kernel
private def label1055 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right1055 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok1055 : backed 7 g1055 label1055 right1055 = true := by decide +kernel
theorem sym1040 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1040.done (Solved 7 T B) :=
  (Book.pair 1048 (Book.pair 1044 (Book.pair 1042 (Book.pair 1041 (by_marks (by decide) h ok1040) (by_marks (by decide) h ok1041)) (Book.pair 1043 (by_marks (by decide) h ok1042) (by_marks (by decide) h ok1043))) (Book.pair 1046 (Book.pair 1045 (by_marks (by decide) h ok1044) (by_marks (by decide) h ok1045)) (Book.pair 1047 (by_marks (by decide) h ok1046) (by_marks (by decide) h ok1047)))) (Book.pair 1052 (Book.pair 1050 (Book.pair 1049 (by_marks (by decide) h ok1048) (by_marks (by decide) h ok1049)) (Book.pair 1051 (by_marks (by decide) h ok1050) (by_marks (by decide) h ok1051))) (Book.pair 1054 (Book.pair 1053 (by_marks (by decide) h ok1052) (by_marks (by decide) h ok1053)) (Book.pair 1055 (by_marks (by decide) h ok1054) (by_marks (by decide) h ok1055)))))
private def label1056 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false]
private def right1056 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1056 : backed 7 g1056 label1056 right1056 = true := by decide +kernel
private def label1057 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 false]
private def right1057 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok1057 : backed 7 g1057 label1057 right1057 = true := by decide +kernel
private def label1058 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 true]
private def right1058 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok1058 : backed 7 g1058 label1058 right1058 = true := by decide +kernel
private def label1059 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1059 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1059 : backed 7 g1059 label1059 right1059 = true := by decide +kernel
private def label1060 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 1 false]
private def right1060 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok1060 : backed 7 g1060 label1060 right1060 = true := by decide +kernel
private def label1061 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 false]
private def right1061 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1061 : backed 7 g1061 label1061 right1061 = true := by decide +kernel
private def label1062 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 true]
private def right1062 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok1062 : backed 7 g1062 label1062 right1062 = true := by decide +kernel
private def label1063 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1063 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1063 : backed 7 g1063 label1063 right1063 = true := by decide +kernel
private def label1064 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false]
private def right1064 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1064 : backed 7 g1064 label1064 right1064 = true := by decide +kernel
private def label1065 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 false,.aux 0 0 false]
private def right1065 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1065 : backed 7 g1065 label1065 right1065 = true := by decide +kernel
private def label1066 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 2 0 true,.aux 2 0 true]
private def right1066 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok1066 : backed 7 g1066 label1066 right1066 = true := by decide +kernel
private def label1067 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 false,.aux 0 0 false]
private def right1067 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1067 : backed 7 g1067 label1067 right1067 = true := by decide +kernel
private def label1068 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 2 0 true,.aux 2 0 true]
private def right1068 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok1068 : backed 7 g1068 label1068 right1068 = true := by decide +kernel
private def label1069 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1]
private def right1069 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1]
private theorem ok1069 : backed 7 g1069 label1069 right1069 = true := by decide +kernel
private def label1070 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false]
private def right1070 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true]
private theorem ok1070 : backed 7 g1070 label1070 right1070 = true := by decide +kernel
private def label1071 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 0 true]
private def right1071 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 0 false]
private theorem ok1071 : backed 7 g1071 label1071 right1071 = true := by decide +kernel
theorem sym1056 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1056.done (Solved 7 T B) :=
  (Book.pair 1064 (Book.pair 1060 (Book.pair 1058 (Book.pair 1057 (by_marks (by decide) h ok1056) (by_marks (by decide) h ok1057)) (Book.pair 1059 (by_marks (by decide) h ok1058) (by_marks (by decide) h ok1059))) (Book.pair 1062 (Book.pair 1061 (by_marks (by decide) h ok1060) (by_marks (by decide) h ok1061)) (Book.pair 1063 (by_marks (by decide) h ok1062) (by_marks (by decide) h ok1063)))) (Book.pair 1068 (Book.pair 1066 (Book.pair 1065 (by_marks (by decide) h ok1064) (by_marks (by decide) h ok1065)) (Book.pair 1067 (by_marks (by decide) h ok1066) (by_marks (by decide) h ok1067))) (Book.pair 1070 (Book.pair 1069 (by_marks (by decide) h ok1068) (by_marks (by decide) h ok1069)) (Book.pair 1071 (by_marks (by decide) h ok1070) (by_marks (by decide) h ok1071)))))
private def label1072 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false]
private def right1072 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true]
private theorem ok1072 : backed 7 g1072 label1072 right1072 = true := by decide +kernel
private def label1073 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right1073 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok1073 : backed 7 g1073 label1073 right1073 = true := by decide +kernel
private def label1074 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false]
private def right1074 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1074 : backed 7 g1074 label1074 right1074 = true := by decide +kernel
private def label1075 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 false]
private def right1075 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 2 0 false,.aux 0 0 true]
private theorem ok1075 : backed 7 g1075 label1075 right1075 = true := by decide +kernel
private def label1076 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1076 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1076 : backed 7 g1076 label1076 right1076 = true := by decide +kernel
private def label1077 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 1 false]
private def right1077 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 2 0 false,.aux 0 0 true]
private theorem ok1077 : backed 7 g1077 label1077 right1077 = true := by decide +kernel
private def label1078 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 false]
private def right1078 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1078 : backed 7 g1078 label1078 right1078 = true := by decide +kernel
private def label1079 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1079 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1079 : backed 7 g1079 label1079 right1079 = true := by decide +kernel
private def label1080 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false]
private def right1080 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1080 : backed 7 g1080 label1080 right1080 = true := by decide +kernel
private def label1081 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 true]
private def right1081 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true]
private theorem ok1081 : backed 7 g1081 label1081 right1081 = true := by decide +kernel
private def label1082 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 1 0 false]
private def right1082 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 1 0 true]
private theorem ok1082 : backed 7 g1082 label1082 right1082 = true := by decide +kernel
private def label1083 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 true]
private def right1083 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true]
private theorem ok1083 : backed 7 g1083 label1083 right1083 = true := by decide +kernel
private def label1084 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right1084 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok1084 : backed 7 g1084 label1084 right1084 = true := by decide +kernel
private def label1085 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 1 0 false]
private def right1085 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok1085 : backed 7 g1085 label1085 right1085 = true := by decide +kernel
private def label1086 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private def right1086 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok1086 : backed 7 g1086 label1086 right1086 = true := by decide +kernel
private def label1087 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 1 0 false]
private def right1087 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private theorem ok1087 : backed 7 g1087 label1087 right1087 = true := by decide +kernel
theorem sym1072 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1072.done (Solved 7 T B) :=
  (Book.pair 1080 (Book.pair 1076 (Book.pair 1074 (Book.pair 1073 (by_marks (by decide) h ok1072) (by_marks (by decide) h ok1073)) (Book.pair 1075 (by_marks (by decide) h ok1074) (by_marks (by decide) h ok1075))) (Book.pair 1078 (Book.pair 1077 (by_marks (by decide) h ok1076) (by_marks (by decide) h ok1077)) (Book.pair 1079 (by_marks (by decide) h ok1078) (by_marks (by decide) h ok1079)))) (Book.pair 1084 (Book.pair 1082 (Book.pair 1081 (by_marks (by decide) h ok1080) (by_marks (by decide) h ok1081)) (Book.pair 1083 (by_marks (by decide) h ok1082) (by_marks (by decide) h ok1083))) (Book.pair 1086 (Book.pair 1085 (by_marks (by decide) h ok1084) (by_marks (by decide) h ok1085)) (Book.pair 1087 (by_marks (by decide) h ok1086) (by_marks (by decide) h ok1087)))))
private def label1088 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 true]
private def right1088 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1088 : backed 7 g1088 label1088 right1088 = true := by decide +kernel
private def label1089 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 1 true]
private def right1089 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private theorem ok1089 : backed 7 g1089 label1089 right1089 = true := by decide +kernel
private def label1090 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 true]
private def right1090 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1090 : backed 7 g1090 label1090 right1090 = true := by decide +kernel
private def label1091 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 1 0 false]
private def right1091 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private theorem ok1091 : backed 7 g1091 label1091 right1091 = true := by decide +kernel
private def label1092 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 0 true]
private def right1092 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1092 : backed 7 g1092 label1092 right1092 = true := by decide +kernel
private def label1093 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 true]
private def right1093 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1093 : backed 7 g1093 label1093 right1093 = true := by decide +kernel
private def label1094 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 true]
private def right1094 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok1094 : backed 7 g1094 label1094 right1094 = true := by decide +kernel
private def label1095 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1095 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1095 : backed 7 g1095 label1095 right1095 = true := by decide +kernel
private def label1096 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false]
private def right1096 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1096 : backed 7 g1096 label1096 right1096 = true := by decide +kernel
private def label1097 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 false,.aux 1 0 false]
private def right1097 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 1 0 true]
private theorem ok1097 : backed 7 g1097 label1097 right1097 = true := by decide +kernel
private def label1098 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 false,.aux 0 0 true]
private def right1098 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1098 : backed 7 g1098 label1098 right1098 = true := by decide +kernel
private def label1099 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 1 0 false]
private def right1099 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok1099 : backed 7 g1099 label1099 right1099 = true := by decide +kernel
private def label1100 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 0 0 true]
private def right1100 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false,.aux 0 0 true]
private theorem ok1100 : backed 7 g1100 label1100 right1100 = true := by decide +kernel
private def label1101 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 1 0 false]
private def right1101 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false,.aux 1 0 true]
private theorem ok1101 : backed 7 g1101 label1101 right1101 = true := by decide +kernel
private def label1102 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 1 0 false]
private def right1102 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok1102 : backed 7 g1102 label1102 right1102 = true := by decide +kernel
private def label1103 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 0 0 true]
private def right1103 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 2 0 false,.aux 0 0 true]
private theorem ok1103 : backed 7 g1103 label1103 right1103 = true := by decide +kernel
theorem sym1088 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1088.done (Solved 7 T B) :=
  (Book.pair 1096 (Book.pair 1092 (Book.pair 1090 (Book.pair 1089 (by_marks (by decide) h ok1088) (by_marks (by decide) h ok1089)) (Book.pair 1091 (by_marks (by decide) h ok1090) (by_marks (by decide) h ok1091))) (Book.pair 1094 (Book.pair 1093 (by_marks (by decide) h ok1092) (by_marks (by decide) h ok1093)) (Book.pair 1095 (by_marks (by decide) h ok1094) (by_marks (by decide) h ok1095)))) (Book.pair 1100 (Book.pair 1098 (Book.pair 1097 (by_marks (by decide) h ok1096) (by_marks (by decide) h ok1097)) (Book.pair 1099 (by_marks (by decide) h ok1098) (by_marks (by decide) h ok1099))) (Book.pair 1102 (Book.pair 1101 (by_marks (by decide) h ok1100) (by_marks (by decide) h ok1101)) (Book.pair 1103 (by_marks (by decide) h ok1102) (by_marks (by decide) h ok1103)))))
private def label1104 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 1 0 false]
private def right1104 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 false,.aux 1 0 true]
private theorem ok1104 : backed 7 g1104 label1104 right1104 = true := by decide +kernel
private def label1105 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 false,.aux 0 0 false]
private def right1105 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1105 : backed 7 g1105 label1105 right1105 = true := by decide +kernel
private def label1106 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 2 0 true,.aux 2 0 true]
private def right1106 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok1106 : backed 7 g1106 label1106 right1106 = true := by decide +kernel
private def label1107 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 true]
private def right1107 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true]
private theorem ok1107 : backed 7 g1107 label1107 right1107 = true := by decide +kernel
private def label1108 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 true]
private def right1108 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true]
private theorem ok1108 : backed 7 g1108 label1108 right1108 = true := by decide +kernel
private def label1109 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right1109 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok1109 : backed 7 g1109 label1109 right1109 = true := by decide +kernel
private def label1110 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 0 false]
private def right1110 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 0 false]
private theorem ok1110 : backed 7 g1110 label1110 right1110 = true := by decide +kernel
private def label1111 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true]
private def right1111 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 2 0 false,.aux 0 0 true]
private theorem ok1111 : backed 7 g1111 label1111 right1111 = true := by decide +kernel
private def label1112 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 true]
private def right1112 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1112 : backed 7 g1112 label1112 right1112 = true := by decide +kernel
private def label1113 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 1 true]
private def right1113 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 2 0 false,.aux 0 0 true]
private theorem ok1113 : backed 7 g1113 label1113 right1113 = true := by decide +kernel
private def label1114 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 true]
private def right1114 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1114 : backed 7 g1114 label1114 right1114 = true := by decide +kernel
private def label1115 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 0 true]
private def right1115 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1115 : backed 7 g1115 label1115 right1115 = true := by decide +kernel
private def label1116 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 true]
private def right1116 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1116 : backed 7 g1116 label1116 right1116 = true := by decide +kernel
private def label1117 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 2 0 false]
private def right1117 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 2 0 false]
private theorem ok1117 : backed 7 g1117 label1117 right1117 = true := by decide +kernel
private def label1118 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1118 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1118 : backed 7 g1118 label1118 right1118 = true := by decide +kernel
private def label1119 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 2 0 false]
private def right1119 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 2 0 false]
private theorem ok1119 : backed 7 g1119 label1119 right1119 = true := by decide +kernel
theorem sym1104 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1104.done (Solved 7 T B) :=
  (Book.pair 1112 (Book.pair 1108 (Book.pair 1106 (Book.pair 1105 (by_marks (by decide) h ok1104) (by_marks (by decide) h ok1105)) (Book.pair 1107 (by_marks (by decide) h ok1106) (by_marks (by decide) h ok1107))) (Book.pair 1110 (Book.pair 1109 (by_marks (by decide) h ok1108) (by_marks (by decide) h ok1109)) (Book.pair 1111 (by_marks (by decide) h ok1110) (by_marks (by decide) h ok1111)))) (Book.pair 1116 (Book.pair 1114 (Book.pair 1113 (by_marks (by decide) h ok1112) (by_marks (by decide) h ok1113)) (Book.pair 1115 (by_marks (by decide) h ok1114) (by_marks (by decide) h ok1115))) (Book.pair 1118 (Book.pair 1117 (by_marks (by decide) h ok1116) (by_marks (by decide) h ok1117)) (Book.pair 1119 (by_marks (by decide) h ok1118) (by_marks (by decide) h ok1119)))))
private def label1120 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false]
private def right1120 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1120 : backed 7 g1120 label1120 right1120 = true := by decide +kernel
private def label1121 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true]
private def right1121 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1121 : backed 7 g1121 label1121 right1121 = true := by decide +kernel
private def label1122 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 0 0 true]
private def right1122 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 0 0 true]
private theorem ok1122 : backed 7 g1122 label1122 right1122 = true := by decide +kernel
private def label1123 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 1 0 false]
private def right1123 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok1123 : backed 7 g1123 label1123 right1123 = true := by decide +kernel
private def label1124 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1124 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1124 : backed 7 g1124 label1124 right1124 = true := by decide +kernel
private def label1125 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 0 1 true]
private def right1125 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 0 0 true]
private theorem ok1125 : backed 7 g1125 label1125 right1125 = true := by decide +kernel
private def label1126 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 1 true]
private def right1126 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1126 : backed 7 g1126 label1126 right1126 = true := by decide +kernel
private def label1127 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 1 0 false]
private def right1127 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok1127 : backed 7 g1127 label1127 right1127 = true := by decide +kernel
private def label1128 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1128 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1128 : backed 7 g1128 label1128 right1128 = true := by decide +kernel
private def label1129 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true]
private def right1129 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1129 : backed 7 g1129 label1129 right1129 = true := by decide +kernel
private def label1130 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 1 0 false]
private def right1130 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok1130 : backed 7 g1130 label1130 right1130 = true := by decide +kernel
private def label1131 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1131 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1131 : backed 7 g1131 label1131 right1131 = true := by decide +kernel
private def label1132 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true]
private def right1132 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1132 : backed 7 g1132 label1132 right1132 = true := by decide +kernel
private def label1133 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 1 0 false,.aux 0 0 true]
private def right1133 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 1 0 true,.aux 0 0 true]
private theorem ok1133 : backed 7 g1133 label1133 right1133 = true := by decide +kernel
private def label1134 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 1 0 false,.aux 1 0 false]
private def right1134 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1134 : backed 7 g1134 label1134 right1134 = true := by decide +kernel
private def label1135 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 true]
private def right1135 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1135 : backed 7 g1135 label1135 right1135 = true := by decide +kernel
theorem sym1120 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1120.done (Solved 7 T B) :=
  (Book.pair 1128 (Book.pair 1124 (Book.pair 1122 (Book.pair 1121 (by_marks (by decide) h ok1120) (by_marks (by decide) h ok1121)) (Book.pair 1123 (by_marks (by decide) h ok1122) (by_marks (by decide) h ok1123))) (Book.pair 1126 (Book.pair 1125 (by_marks (by decide) h ok1124) (by_marks (by decide) h ok1125)) (Book.pair 1127 (by_marks (by decide) h ok1126) (by_marks (by decide) h ok1127)))) (Book.pair 1132 (Book.pair 1130 (Book.pair 1129 (by_marks (by decide) h ok1128) (by_marks (by decide) h ok1129)) (Book.pair 1131 (by_marks (by decide) h ok1130) (by_marks (by decide) h ok1131))) (Book.pair 1134 (Book.pair 1133 (by_marks (by decide) h ok1132) (by_marks (by decide) h ok1133)) (Book.pair 1135 (by_marks (by decide) h ok1134) (by_marks (by decide) h ok1135)))))
private def label1136 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 0 0 true]
private def right1136 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 0 0 false]
private theorem ok1136 : backed 7 g1136 label1136 right1136 = true := by decide +kernel
private def label1137 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 1 0 false]
private def right1137 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1137 : backed 7 g1137 label1137 right1137 = true := by decide +kernel
private def label1138 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 1 0 false,.aux 1 0 false]
private def right1138 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1138 : backed 7 g1138 label1138 right1138 = true := by decide +kernel
private def label1139 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 true]
private def right1139 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1139 : backed 7 g1139 label1139 right1139 = true := by decide +kernel
private def label1140 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 1 0 false]
private def right1140 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1140 : backed 7 g1140 label1140 right1140 = true := by decide +kernel
private def label1141 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 1 0 false,.aux 2 0 true]
private def right1141 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 1 0 true,.aux 2 0 false]
private theorem ok1141 : backed 7 g1141 label1141 right1141 = true := by decide +kernel
private def label1142 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 2 0 true]
private def right1142 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 2 0 false]
private theorem ok1142 : backed 7 g1142 label1142 right1142 = true := by decide +kernel
private def label1143 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 1 0 false,.aux 1 0 false]
private def right1143 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1143 : backed 7 g1143 label1143 right1143 = true := by decide +kernel
private def label1144 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 true]
private def right1144 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1144 : backed 7 g1144 label1144 right1144 = true := by decide +kernel
private def label1145 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 1 0 false]
private def right1145 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1145 : backed 7 g1145 label1145 right1145 = true := by decide +kernel
private def label1146 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 0 0 false]
private def right1146 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 0 0 false]
private theorem ok1146 : backed 7 g1146 label1146 right1146 = true := by decide +kernel
private def label1147 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true]
private def right1147 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1147 : backed 7 g1147 label1147 right1147 = true := by decide +kernel
private def label1148 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1148 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1148 : backed 7 g1148 label1148 right1148 = true := by decide +kernel
private def label1149 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 1 true]
private def right1149 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1149 : backed 7 g1149 label1149 right1149 = true := by decide +kernel
private def label1150 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1150 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1150 : backed 7 g1150 label1150 right1150 = true := by decide +kernel
private def label1151 : List Mark := [.root,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true]
private def right1151 : List Mark := [.root,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1151 : backed 7 g1151 label1151 right1151 = true := by decide +kernel
theorem sym1136 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1136.done (Solved 7 T B) :=
  (Book.pair 1144 (Book.pair 1140 (Book.pair 1138 (Book.pair 1137 (by_marks (by decide) h ok1136) (by_marks (by decide) h ok1137)) (Book.pair 1139 (by_marks (by decide) h ok1138) (by_marks (by decide) h ok1139))) (Book.pair 1142 (Book.pair 1141 (by_marks (by decide) h ok1140) (by_marks (by decide) h ok1141)) (Book.pair 1143 (by_marks (by decide) h ok1142) (by_marks (by decide) h ok1143)))) (Book.pair 1148 (Book.pair 1146 (Book.pair 1145 (by_marks (by decide) h ok1144) (by_marks (by decide) h ok1145)) (Book.pair 1147 (by_marks (by decide) h ok1146) (by_marks (by decide) h ok1147))) (Book.pair 1150 (Book.pair 1149 (by_marks (by decide) h ok1148) (by_marks (by decide) h ok1149)) (Book.pair 1151 (by_marks (by decide) h ok1150) (by_marks (by decide) h ok1151)))))

end MelissenBridge.Graphs.C7
