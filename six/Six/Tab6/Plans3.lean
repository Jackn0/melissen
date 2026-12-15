import Six.Tab6.Book
import Six.Symbolic

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C6
open Malfatti Coding Coding.Tab6

open MelissenBridge.Model
private theorem one3 (T : Triangle) {g : Graph} {p : Plan} (h : planOK 6 g p = true) :
    (Book.single g).done (Solved 6 T (goal T 6)) := planned T (by decide) h
def planS864 : Plan := ⟨0,2,0,[.root,.stem 1 0,.stem 1 1,.aux 1 1 false,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok864 : planOK 6 g864 planS864 = true := by decide +kernel
def planS865 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok865 : planOK 6 g865 planS865 = true := by decide +kernel
def planS866 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok866 : planOK 6 g866 planS866 = true := by decide +kernel
def planS867 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok867 : planOK 6 g867 planS867 = true := by decide +kernel
def planS868 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok868 : planOK 6 g868 planS868 = true := by decide +kernel
def planS869 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok869 : planOK 6 g869 planS869 = true := by decide +kernel
def planS870 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok870 : planOK 6 g870 planS870 = true := by decide +kernel
def planS871 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok871 : planOK 6 g871 planS871 = true := by decide +kernel
def planS872 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 false,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok872 : planOK 6 g872 planS872 = true := by decide +kernel
def planS873 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 false,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok873 : planOK 6 g873 planS873 = true := by decide +kernel
def planS874 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 false,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok874 : planOK 6 g874 planS874 = true := by decide +kernel
def planS875 : Plan := ⟨0,2,0,[.root,.stem 1 0,.stem 1 1,.aux 1 1 false,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok875 : planOK 6 g875 planS875 = true := by decide +kernel
def planS876 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok876 : planOK 6 g876 planS876 = true := by decide +kernel
def planS877 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok877 : planOK 6 g877 planS877 = true := by decide +kernel
def planS878 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok878 : planOK 6 g878 planS878 = true := by decide +kernel
def planS879 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 false,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok879 : planOK 6 g879 planS879 = true := by decide +kernel
theorem sym864 (T : Triangle) : part864.done (Solved 6 T (goal T 6)) :=
  (Book.pair 872 (Book.pair 868 (Book.pair 866 (Book.pair 865 (one3 T ok864) (one3 T ok865)) (Book.pair 867 (one3 T ok866) (one3 T ok867))) (Book.pair 870 (Book.pair 869 (one3 T ok868) (one3 T ok869)) (Book.pair 871 (one3 T ok870) (one3 T ok871)))) (Book.pair 876 (Book.pair 874 (Book.pair 873 (one3 T ok872) (one3 T ok873)) (Book.pair 875 (one3 T ok874) (one3 T ok875))) (Book.pair 878 (Book.pair 877 (one3 T ok876) (one3 T ok877)) (Book.pair 879 (one3 T ok878) (one3 T ok879)))))
def planS880 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 false,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok880 : planOK 6 g880 planS880 = true := by decide +kernel
def planS881 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok881 : planOK 6 g881 planS881 = true := by decide +kernel
def planS882 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok882 : planOK 6 g882 planS882 = true := by decide +kernel
def planS883 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok883 : planOK 6 g883 planS883 = true := by decide +kernel
def planS884 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok884 : planOK 6 g884 planS884 = true := by decide +kernel
def planS885 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok885 : planOK 6 g885 planS885 = true := by decide +kernel
def planS886 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false,.aux 1 0 true]⟩
private theorem ok886 : planOK 6 g886 planS886 = true := by decide +kernel
def planS887 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok887 : planOK 6 g887 planS887 = true := by decide +kernel
def planS888 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok888 : planOK 6 g888 planS888 = true := by decide +kernel
def planS889 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok889 : planOK 6 g889 planS889 = true := by decide +kernel
def planS890 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false,.aux 1 0 true]⟩
private theorem ok890 : planOK 6 g890 planS890 = true := by decide +kernel
def planS891 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok891 : planOK 6 g891 planS891 = true := by decide +kernel
def planS892 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok892 : planOK 6 g892 planS892 = true := by decide +kernel
def planS893 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 true,.aux 1 0 false]⟩
private theorem ok893 : planOK 6 g893 planS893 = true := by decide +kernel
def planS894 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok894 : planOK 6 g894 planS894 = true := by decide +kernel
def planS895 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok895 : planOK 6 g895 planS895 = true := by decide +kernel
theorem sym880 (T : Triangle) : part880.done (Solved 6 T (goal T 6)) :=
  (Book.pair 888 (Book.pair 884 (Book.pair 882 (Book.pair 881 (one3 T ok880) (one3 T ok881)) (Book.pair 883 (one3 T ok882) (one3 T ok883))) (Book.pair 886 (Book.pair 885 (one3 T ok884) (one3 T ok885)) (Book.pair 887 (one3 T ok886) (one3 T ok887)))) (Book.pair 892 (Book.pair 890 (Book.pair 889 (one3 T ok888) (one3 T ok889)) (Book.pair 891 (one3 T ok890) (one3 T ok891))) (Book.pair 894 (Book.pair 893 (one3 T ok892) (one3 T ok893)) (Book.pair 895 (one3 T ok894) (one3 T ok895)))))
def planS896 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok896 : planOK 6 g896 planS896 = true := by decide +kernel
def planS897 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok897 : planOK 6 g897 planS897 = true := by decide +kernel
def planS898 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok898 : planOK 6 g898 planS898 = true := by decide +kernel
def planS899 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok899 : planOK 6 g899 planS899 = true := by decide +kernel
def planS900 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok900 : planOK 6 g900 planS900 = true := by decide +kernel
def planS901 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok901 : planOK 6 g901 planS901 = true := by decide +kernel
def planS902 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok902 : planOK 6 g902 planS902 = true := by decide +kernel
def planS903 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok903 : planOK 6 g903 planS903 = true := by decide +kernel
def planS904 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok904 : planOK 6 g904 planS904 = true := by decide +kernel
def planS905 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok905 : planOK 6 g905 planS905 = true := by decide +kernel
def planS906 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok906 : planOK 6 g906 planS906 = true := by decide +kernel
def planS907 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok907 : planOK 6 g907 planS907 = true := by decide +kernel
def planS908 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok908 : planOK 6 g908 planS908 = true := by decide +kernel
def planS909 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok909 : planOK 6 g909 planS909 = true := by decide +kernel
def planS910 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok910 : planOK 6 g910 planS910 = true := by decide +kernel
def planS911 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok911 : planOK 6 g911 planS911 = true := by decide +kernel
theorem sym896 (T : Triangle) : part896.done (Solved 6 T (goal T 6)) :=
  (Book.pair 904 (Book.pair 900 (Book.pair 898 (Book.pair 897 (one3 T ok896) (one3 T ok897)) (Book.pair 899 (one3 T ok898) (one3 T ok899))) (Book.pair 902 (Book.pair 901 (one3 T ok900) (one3 T ok901)) (Book.pair 903 (one3 T ok902) (one3 T ok903)))) (Book.pair 908 (Book.pair 906 (Book.pair 905 (one3 T ok904) (one3 T ok905)) (Book.pair 907 (one3 T ok906) (one3 T ok907))) (Book.pair 910 (Book.pair 909 (one3 T ok908) (one3 T ok909)) (Book.pair 911 (one3 T ok910) (one3 T ok911)))))
def planS912 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok912 : planOK 6 g912 planS912 = true := by decide +kernel
def planS913 : Plan := ⟨4,0,1,[.root,.stem 2 0,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1]⟩
private theorem ok913 : planOK 6 g913 planS913 = true := by decide +kernel
def planS914 : Plan := ⟨3,0,1,[.root,.stem 2 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false]⟩
private theorem ok914 : planOK 6 g914 planS914 = true := by decide +kernel
def planS915 : Plan := ⟨3,0,1,[.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 2 0 true]⟩
private theorem ok915 : planOK 6 g915 planS915 = true := by decide +kernel
def planS916 : Plan := ⟨3,0,1,[.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false]⟩
private theorem ok916 : planOK 6 g916 planS916 = true := by decide +kernel
def planS917 : Plan := ⟨3,0,1,[.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false]⟩
private theorem ok917 : planOK 6 g917 planS917 = true := by decide +kernel
def planS918 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok918 : planOK 6 g918 planS918 = true := by decide +kernel
def planS919 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 false]⟩
private theorem ok919 : planOK 6 g919 planS919 = true := by decide +kernel
def planS920 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok920 : planOK 6 g920 planS920 = true := by decide +kernel
def planS921 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok921 : planOK 6 g921 planS921 = true := by decide +kernel
def planS922 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 1 false]⟩
private theorem ok922 : planOK 6 g922 planS922 = true := by decide +kernel
def planS923 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 false]⟩
private theorem ok923 : planOK 6 g923 planS923 = true := by decide +kernel
def planS924 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok924 : planOK 6 g924 planS924 = true := by decide +kernel
def planS925 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok925 : planOK 6 g925 planS925 = true := by decide +kernel
def planS926 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok926 : planOK 6 g926 planS926 = true := by decide +kernel
def planS927 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok927 : planOK 6 g927 planS927 = true := by decide +kernel
theorem sym912 (T : Triangle) : part912.done (Solved 6 T (goal T 6)) :=
  (Book.pair 920 (Book.pair 916 (Book.pair 914 (Book.pair 913 (one3 T ok912) (one3 T ok913)) (Book.pair 915 (one3 T ok914) (one3 T ok915))) (Book.pair 918 (Book.pair 917 (one3 T ok916) (one3 T ok917)) (Book.pair 919 (one3 T ok918) (one3 T ok919)))) (Book.pair 924 (Book.pair 922 (Book.pair 921 (one3 T ok920) (one3 T ok921)) (Book.pair 923 (one3 T ok922) (one3 T ok923))) (Book.pair 926 (Book.pair 925 (one3 T ok924) (one3 T ok925)) (Book.pair 927 (one3 T ok926) (one3 T ok927)))))
def planS928 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok928 : planOK 6 g928 planS928 = true := by decide +kernel
def planS929 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok929 : planOK 6 g929 planS929 = true := by decide +kernel
def planS930 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok930 : planOK 6 g930 planS930 = true := by decide +kernel
def planS931 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok931 : planOK 6 g931 planS931 = true := by decide +kernel
def planS932 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok932 : planOK 6 g932 planS932 = true := by decide +kernel
def planS933 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok933 : planOK 6 g933 planS933 = true := by decide +kernel
def planS934 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok934 : planOK 6 g934 planS934 = true := by decide +kernel
def planS935 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok935 : planOK 6 g935 planS935 = true := by decide +kernel
def planS936 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok936 : planOK 6 g936 planS936 = true := by decide +kernel
def planS937 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok937 : planOK 6 g937 planS937 = true := by decide +kernel
def planS938 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok938 : planOK 6 g938 planS938 = true := by decide +kernel
def planS939 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok939 : planOK 6 g939 planS939 = true := by decide +kernel
def planS940 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok940 : planOK 6 g940 planS940 = true := by decide +kernel
def planS941 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok941 : planOK 6 g941 planS941 = true := by decide +kernel
def planS942 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok942 : planOK 6 g942 planS942 = true := by decide +kernel
def planS943 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok943 : planOK 6 g943 planS943 = true := by decide +kernel
theorem sym928 (T : Triangle) : part928.done (Solved 6 T (goal T 6)) :=
  (Book.pair 936 (Book.pair 932 (Book.pair 930 (Book.pair 929 (one3 T ok928) (one3 T ok929)) (Book.pair 931 (one3 T ok930) (one3 T ok931))) (Book.pair 934 (Book.pair 933 (one3 T ok932) (one3 T ok933)) (Book.pair 935 (one3 T ok934) (one3 T ok935)))) (Book.pair 940 (Book.pair 938 (Book.pair 937 (one3 T ok936) (one3 T ok937)) (Book.pair 939 (one3 T ok938) (one3 T ok939))) (Book.pair 942 (Book.pair 941 (one3 T ok940) (one3 T ok941)) (Book.pair 943 (one3 T ok942) (one3 T ok943)))))
def planS944 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok944 : planOK 6 g944 planS944 = true := by decide +kernel
def planS945 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok945 : planOK 6 g945 planS945 = true := by decide +kernel
def planS946 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok946 : planOK 6 g946 planS946 = true := by decide +kernel
def planS947 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok947 : planOK 6 g947 planS947 = true := by decide +kernel
def planS948 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok948 : planOK 6 g948 planS948 = true := by decide +kernel
def planS949 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok949 : planOK 6 g949 planS949 = true := by decide +kernel
def planS950 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok950 : planOK 6 g950 planS950 = true := by decide +kernel
def planS951 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok951 : planOK 6 g951 planS951 = true := by decide +kernel
def planS952 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok952 : planOK 6 g952 planS952 = true := by decide +kernel
def planS953 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok953 : planOK 6 g953 planS953 = true := by decide +kernel
def planS954 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok954 : planOK 6 g954 planS954 = true := by decide +kernel
def planS955 : Plan := ⟨3,0,1,[.root,.stem 2 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 true]⟩
private theorem ok955 : planOK 6 g955 planS955 = true := by decide +kernel
def planS956 : Plan := ⟨3,0,1,[.root,.stem 2 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 true]⟩
private theorem ok956 : planOK 6 g956 planS956 = true := by decide +kernel
def planS957 : Plan := ⟨3,0,1,[.root,.stem 2 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]⟩
private theorem ok957 : planOK 6 g957 planS957 = true := by decide +kernel
def planS958 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true]⟩
private theorem ok958 : planOK 6 g958 planS958 = true := by decide +kernel
def planS959 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok959 : planOK 6 g959 planS959 = true := by decide +kernel
theorem sym944 (T : Triangle) : part944.done (Solved 6 T (goal T 6)) :=
  (Book.pair 952 (Book.pair 948 (Book.pair 946 (Book.pair 945 (one3 T ok944) (one3 T ok945)) (Book.pair 947 (one3 T ok946) (one3 T ok947))) (Book.pair 950 (Book.pair 949 (one3 T ok948) (one3 T ok949)) (Book.pair 951 (one3 T ok950) (one3 T ok951)))) (Book.pair 956 (Book.pair 954 (Book.pair 953 (one3 T ok952) (one3 T ok953)) (Book.pair 955 (one3 T ok954) (one3 T ok955))) (Book.pair 958 (Book.pair 957 (one3 T ok956) (one3 T ok957)) (Book.pair 959 (one3 T ok958) (one3 T ok959)))))
def planS960 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 1 true]⟩
private theorem ok960 : planOK 6 g960 planS960 = true := by decide +kernel
def planS961 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 true]⟩
private theorem ok961 : planOK 6 g961 planS961 = true := by decide +kernel
def planS962 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 0 true]⟩
private theorem ok962 : planOK 6 g962 planS962 = true := by decide +kernel
def planS963 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 true]⟩
private theorem ok963 : planOK 6 g963 planS963 = true := by decide +kernel
def planS964 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok964 : planOK 6 g964 planS964 = true := by decide +kernel
def planS965 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok965 : planOK 6 g965 planS965 = true := by decide +kernel
def planS966 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok966 : planOK 6 g966 planS966 = true := by decide +kernel
def planS967 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok967 : planOK 6 g967 planS967 = true := by decide +kernel
def planS968 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 0 0 true]⟩
private theorem ok968 : planOK 6 g968 planS968 = true := by decide +kernel
def planS969 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok969 : planOK 6 g969 planS969 = true := by decide +kernel
def planS970 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 0 0 true]⟩
private theorem ok970 : planOK 6 g970 planS970 = true := by decide +kernel
def planS971 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok971 : planOK 6 g971 planS971 = true := by decide +kernel
def planS972 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok972 : planOK 6 g972 planS972 = true := by decide +kernel
def planS973 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok973 : planOK 6 g973 planS973 = true := by decide +kernel
def planS974 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok974 : planOK 6 g974 planS974 = true := by decide +kernel
def planS975 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok975 : planOK 6 g975 planS975 = true := by decide +kernel
theorem sym960 (T : Triangle) : part960.done (Solved 6 T (goal T 6)) :=
  (Book.pair 968 (Book.pair 964 (Book.pair 962 (Book.pair 961 (one3 T ok960) (one3 T ok961)) (Book.pair 963 (one3 T ok962) (one3 T ok963))) (Book.pair 966 (Book.pair 965 (one3 T ok964) (one3 T ok965)) (Book.pair 967 (one3 T ok966) (one3 T ok967)))) (Book.pair 972 (Book.pair 970 (Book.pair 969 (one3 T ok968) (one3 T ok969)) (Book.pair 971 (one3 T ok970) (one3 T ok971))) (Book.pair 974 (Book.pair 973 (one3 T ok972) (one3 T ok973)) (Book.pair 975 (one3 T ok974) (one3 T ok975)))))
def planS976 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok976 : planOK 6 g976 planS976 = true := by decide +kernel
def planS977 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok977 : planOK 6 g977 planS977 = true := by decide +kernel
def planS978 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok978 : planOK 6 g978 planS978 = true := by decide +kernel
def planS979 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok979 : planOK 6 g979 planS979 = true := by decide +kernel
def planS980 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok980 : planOK 6 g980 planS980 = true := by decide +kernel
def planS981 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok981 : planOK 6 g981 planS981 = true := by decide +kernel
def planS982 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok982 : planOK 6 g982 planS982 = true := by decide +kernel
def planS983 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok983 : planOK 6 g983 planS983 = true := by decide +kernel
def planS984 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok984 : planOK 6 g984 planS984 = true := by decide +kernel
def planS985 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok985 : planOK 6 g985 planS985 = true := by decide +kernel
def planS986 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok986 : planOK 6 g986 planS986 = true := by decide +kernel
def planS987 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok987 : planOK 6 g987 planS987 = true := by decide +kernel
def planS988 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok988 : planOK 6 g988 planS988 = true := by decide +kernel
def planS989 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok989 : planOK 6 g989 planS989 = true := by decide +kernel
def planS990 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok990 : planOK 6 g990 planS990 = true := by decide +kernel
def planS991 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok991 : planOK 6 g991 planS991 = true := by decide +kernel
theorem sym976 (T : Triangle) : part976.done (Solved 6 T (goal T 6)) :=
  (Book.pair 984 (Book.pair 980 (Book.pair 978 (Book.pair 977 (one3 T ok976) (one3 T ok977)) (Book.pair 979 (one3 T ok978) (one3 T ok979))) (Book.pair 982 (Book.pair 981 (one3 T ok980) (one3 T ok981)) (Book.pair 983 (one3 T ok982) (one3 T ok983)))) (Book.pair 988 (Book.pair 986 (Book.pair 985 (one3 T ok984) (one3 T ok985)) (Book.pair 987 (one3 T ok986) (one3 T ok987))) (Book.pair 990 (Book.pair 989 (one3 T ok988) (one3 T ok989)) (Book.pair 991 (one3 T ok990) (one3 T ok991)))))
def planS992 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok992 : planOK 6 g992 planS992 = true := by decide +kernel
def planS993 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok993 : planOK 6 g993 planS993 = true := by decide +kernel
def planS994 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok994 : planOK 6 g994 planS994 = true := by decide +kernel
def planS995 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok995 : planOK 6 g995 planS995 = true := by decide +kernel
def planS996 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok996 : planOK 6 g996 planS996 = true := by decide +kernel
def planS997 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok997 : planOK 6 g997 planS997 = true := by decide +kernel
def planS998 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok998 : planOK 6 g998 planS998 = true := by decide +kernel
def planS999 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok999 : planOK 6 g999 planS999 = true := by decide +kernel
def planS1000 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1000 : planOK 6 g1000 planS1000 = true := by decide +kernel
def planS1001 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1001 : planOK 6 g1001 planS1001 = true := by decide +kernel
def planS1002 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1002 : planOK 6 g1002 planS1002 = true := by decide +kernel
def planS1003 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1003 : planOK 6 g1003 planS1003 = true := by decide +kernel
def planS1004 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1004 : planOK 6 g1004 planS1004 = true := by decide +kernel
def planS1005 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1005 : planOK 6 g1005 planS1005 = true := by decide +kernel
def planS1006 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1006 : planOK 6 g1006 planS1006 = true := by decide +kernel
def planS1007 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 1 true]⟩
private theorem ok1007 : planOK 6 g1007 planS1007 = true := by decide +kernel
theorem sym992 (T : Triangle) : part992.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1000 (Book.pair 996 (Book.pair 994 (Book.pair 993 (one3 T ok992) (one3 T ok993)) (Book.pair 995 (one3 T ok994) (one3 T ok995))) (Book.pair 998 (Book.pair 997 (one3 T ok996) (one3 T ok997)) (Book.pair 999 (one3 T ok998) (one3 T ok999)))) (Book.pair 1004 (Book.pair 1002 (Book.pair 1001 (one3 T ok1000) (one3 T ok1001)) (Book.pair 1003 (one3 T ok1002) (one3 T ok1003))) (Book.pair 1006 (Book.pair 1005 (one3 T ok1004) (one3 T ok1005)) (Book.pair 1007 (one3 T ok1006) (one3 T ok1007)))))
def planS1008 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1008 : planOK 6 g1008 planS1008 = true := by decide +kernel
def planS1009 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1009 : planOK 6 g1009 planS1009 = true := by decide +kernel
def planS1010 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1010 : planOK 6 g1010 planS1010 = true := by decide +kernel
def planS1011 : Plan := ⟨2,0,1,[.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1011 : planOK 6 g1011 planS1011 = true := by decide +kernel
def planS1012 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1012 : planOK 6 g1012 planS1012 = true := by decide +kernel
def planS1013 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1013 : planOK 6 g1013 planS1013 = true := by decide +kernel
def planS1014 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1014 : planOK 6 g1014 planS1014 = true := by decide +kernel
def planS1015 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1015 : planOK 6 g1015 planS1015 = true := by decide +kernel
def planS1016 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 2 0 true]⟩
private theorem ok1016 : planOK 6 g1016 planS1016 = true := by decide +kernel
def planS1017 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1017 : planOK 6 g1017 planS1017 = true := by decide +kernel
def planS1018 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 false]⟩
private theorem ok1018 : planOK 6 g1018 planS1018 = true := by decide +kernel
def planS1019 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1019 : planOK 6 g1019 planS1019 = true := by decide +kernel
def planS1020 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1020 : planOK 6 g1020 planS1020 = true := by decide +kernel
def planS1021 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1021 : planOK 6 g1021 planS1021 = true := by decide +kernel
def planS1022 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1022 : planOK 6 g1022 planS1022 = true := by decide +kernel
def planS1023 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1023 : planOK 6 g1023 planS1023 = true := by decide +kernel
theorem sym1008 (T : Triangle) : part1008.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1016 (Book.pair 1012 (Book.pair 1010 (Book.pair 1009 (one3 T ok1008) (one3 T ok1009)) (Book.pair 1011 (one3 T ok1010) (one3 T ok1011))) (Book.pair 1014 (Book.pair 1013 (one3 T ok1012) (one3 T ok1013)) (Book.pair 1015 (one3 T ok1014) (one3 T ok1015)))) (Book.pair 1020 (Book.pair 1018 (Book.pair 1017 (one3 T ok1016) (one3 T ok1017)) (Book.pair 1019 (one3 T ok1018) (one3 T ok1019))) (Book.pair 1022 (Book.pair 1021 (one3 T ok1020) (one3 T ok1021)) (Book.pair 1023 (one3 T ok1022) (one3 T ok1023)))))
def planS1024 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1024 : planOK 6 g1024 planS1024 = true := by decide +kernel
def planS1025 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1025 : planOK 6 g1025 planS1025 = true := by decide +kernel
def planS1026 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1026 : planOK 6 g1026 planS1026 = true := by decide +kernel
def planS1027 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1027 : planOK 6 g1027 planS1027 = true := by decide +kernel
def planS1028 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1028 : planOK 6 g1028 planS1028 = true := by decide +kernel
def planS1029 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1029 : planOK 6 g1029 planS1029 = true := by decide +kernel
def planS1030 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1030 : planOK 6 g1030 planS1030 = true := by decide +kernel
def planS1031 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1031 : planOK 6 g1031 planS1031 = true := by decide +kernel
def planS1032 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1032 : planOK 6 g1032 planS1032 = true := by decide +kernel
def planS1033 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1033 : planOK 6 g1033 planS1033 = true := by decide +kernel
def planS1034 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1034 : planOK 6 g1034 planS1034 = true := by decide +kernel
def planS1035 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1035 : planOK 6 g1035 planS1035 = true := by decide +kernel
def planS1036 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1036 : planOK 6 g1036 planS1036 = true := by decide +kernel
def planS1037 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1037 : planOK 6 g1037 planS1037 = true := by decide +kernel
def planS1038 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1038 : planOK 6 g1038 planS1038 = true := by decide +kernel
def planS1039 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1039 : planOK 6 g1039 planS1039 = true := by decide +kernel
theorem sym1024 (T : Triangle) : part1024.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1032 (Book.pair 1028 (Book.pair 1026 (Book.pair 1025 (one3 T ok1024) (one3 T ok1025)) (Book.pair 1027 (one3 T ok1026) (one3 T ok1027))) (Book.pair 1030 (Book.pair 1029 (one3 T ok1028) (one3 T ok1029)) (Book.pair 1031 (one3 T ok1030) (one3 T ok1031)))) (Book.pair 1036 (Book.pair 1034 (Book.pair 1033 (one3 T ok1032) (one3 T ok1033)) (Book.pair 1035 (one3 T ok1034) (one3 T ok1035))) (Book.pair 1038 (Book.pair 1037 (one3 T ok1036) (one3 T ok1037)) (Book.pair 1039 (one3 T ok1038) (one3 T ok1039)))))
def planS1040 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1040 : planOK 6 g1040 planS1040 = true := by decide +kernel
def planS1041 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1041 : planOK 6 g1041 planS1041 = true := by decide +kernel
def planS1042 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1042 : planOK 6 g1042 planS1042 = true := by decide +kernel
def planS1043 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1043 : planOK 6 g1043 planS1043 = true := by decide +kernel
def planS1044 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1044 : planOK 6 g1044 planS1044 = true := by decide +kernel
def planS1045 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1045 : planOK 6 g1045 planS1045 = true := by decide +kernel
def planS1046 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1046 : planOK 6 g1046 planS1046 = true := by decide +kernel
def planS1047 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1047 : planOK 6 g1047 planS1047 = true := by decide +kernel
def planS1048 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1048 : planOK 6 g1048 planS1048 = true := by decide +kernel
def planS1049 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1049 : planOK 6 g1049 planS1049 = true := by decide +kernel
def planS1050 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1050 : planOK 6 g1050 planS1050 = true := by decide +kernel
def planS1051 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1051 : planOK 6 g1051 planS1051 = true := by decide +kernel
def planS1052 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1052 : planOK 6 g1052 planS1052 = true := by decide +kernel
def planS1053 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1053 : planOK 6 g1053 planS1053 = true := by decide +kernel
def planS1054 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1054 : planOK 6 g1054 planS1054 = true := by decide +kernel
def planS1055 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1055 : planOK 6 g1055 planS1055 = true := by decide +kernel
theorem sym1040 (T : Triangle) : part1040.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1048 (Book.pair 1044 (Book.pair 1042 (Book.pair 1041 (one3 T ok1040) (one3 T ok1041)) (Book.pair 1043 (one3 T ok1042) (one3 T ok1043))) (Book.pair 1046 (Book.pair 1045 (one3 T ok1044) (one3 T ok1045)) (Book.pair 1047 (one3 T ok1046) (one3 T ok1047)))) (Book.pair 1052 (Book.pair 1050 (Book.pair 1049 (one3 T ok1048) (one3 T ok1049)) (Book.pair 1051 (one3 T ok1050) (one3 T ok1051))) (Book.pair 1054 (Book.pair 1053 (one3 T ok1052) (one3 T ok1053)) (Book.pair 1055 (one3 T ok1054) (one3 T ok1055)))))
def planS1056 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1056 : planOK 6 g1056 planS1056 = true := by decide +kernel
def planS1057 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1057 : planOK 6 g1057 planS1057 = true := by decide +kernel
def planS1058 : Plan := ⟨1,0,1,[.root,.stem 2 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1058 : planOK 6 g1058 planS1058 = true := by decide +kernel
def planS1059 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1059 : planOK 6 g1059 planS1059 = true := by decide +kernel
def planS1060 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1060 : planOK 6 g1060 planS1060 = true := by decide +kernel
def planS1061 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1061 : planOK 6 g1061 planS1061 = true := by decide +kernel
def planS1062 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1062 : planOK 6 g1062 planS1062 = true := by decide +kernel
def planS1063 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1063 : planOK 6 g1063 planS1063 = true := by decide +kernel
def planS1064 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1064 : planOK 6 g1064 planS1064 = true := by decide +kernel
def planS1065 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1065 : planOK 6 g1065 planS1065 = true := by decide +kernel
def planS1066 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1066 : planOK 6 g1066 planS1066 = true := by decide +kernel
def planS1067 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1067 : planOK 6 g1067 planS1067 = true := by decide +kernel
def planS1068 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1068 : planOK 6 g1068 planS1068 = true := by decide +kernel
def planS1069 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1069 : planOK 6 g1069 planS1069 = true := by decide +kernel
def planS1070 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1070 : planOK 6 g1070 planS1070 = true := by decide +kernel
def planS1071 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok1071 : planOK 6 g1071 planS1071 = true := by decide +kernel
theorem sym1056 (T : Triangle) : part1056.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1064 (Book.pair 1060 (Book.pair 1058 (Book.pair 1057 (one3 T ok1056) (one3 T ok1057)) (Book.pair 1059 (one3 T ok1058) (one3 T ok1059))) (Book.pair 1062 (Book.pair 1061 (one3 T ok1060) (one3 T ok1061)) (Book.pair 1063 (one3 T ok1062) (one3 T ok1063)))) (Book.pair 1068 (Book.pair 1066 (Book.pair 1065 (one3 T ok1064) (one3 T ok1065)) (Book.pair 1067 (one3 T ok1066) (one3 T ok1067))) (Book.pair 1070 (Book.pair 1069 (one3 T ok1068) (one3 T ok1069)) (Book.pair 1071 (one3 T ok1070) (one3 T ok1071)))))
def planS1072 : Plan := ⟨4,1,0,[.root,.stem 1 0,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1]⟩
private theorem ok1072 : planOK 6 g1072 planS1072 = true := by decide +kernel
def planS1073 : Plan := ⟨3,1,0,[.root,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false]⟩
private theorem ok1073 : planOK 6 g1073 planS1073 = true := by decide +kernel
def planS1074 : Plan := ⟨3,1,0,[.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false]⟩
private theorem ok1074 : planOK 6 g1074 planS1074 = true := by decide +kernel
def planS1075 : Plan := ⟨3,1,0,[.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false]⟩
private theorem ok1075 : planOK 6 g1075 planS1075 = true := by decide +kernel
def planS1076 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1076 : planOK 6 g1076 planS1076 = true := by decide +kernel
def planS1077 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1077 : planOK 6 g1077 planS1077 = true := by decide +kernel
def planS1078 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 false]⟩
private theorem ok1078 : planOK 6 g1078 planS1078 = true := by decide +kernel
def planS1079 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1079 : planOK 6 g1079 planS1079 = true := by decide +kernel
def planS1080 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1080 : planOK 6 g1080 planS1080 = true := by decide +kernel
def planS1081 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1081 : planOK 6 g1081 planS1081 = true := by decide +kernel
def planS1082 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1082 : planOK 6 g1082 planS1082 = true := by decide +kernel
def planS1083 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1083 : planOK 6 g1083 planS1083 = true := by decide +kernel
def planS1084 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1084 : planOK 6 g1084 planS1084 = true := by decide +kernel
def planS1085 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1085 : planOK 6 g1085 planS1085 = true := by decide +kernel
def planS1086 : Plan := ⟨3,1,0,[.root,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 true]⟩
private theorem ok1086 : planOK 6 g1086 planS1086 = true := by decide +kernel
def planS1087 : Plan := ⟨3,1,0,[.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 1 0 false]⟩
private theorem ok1087 : planOK 6 g1087 planS1087 = true := by decide +kernel
theorem sym1072 (T : Triangle) : part1072.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1080 (Book.pair 1076 (Book.pair 1074 (Book.pair 1073 (one3 T ok1072) (one3 T ok1073)) (Book.pair 1075 (one3 T ok1074) (one3 T ok1075))) (Book.pair 1078 (Book.pair 1077 (one3 T ok1076) (one3 T ok1077)) (Book.pair 1079 (one3 T ok1078) (one3 T ok1079)))) (Book.pair 1084 (Book.pair 1082 (Book.pair 1081 (one3 T ok1080) (one3 T ok1081)) (Book.pair 1083 (one3 T ok1082) (one3 T ok1083))) (Book.pair 1086 (Book.pair 1085 (one3 T ok1084) (one3 T ok1085)) (Book.pair 1087 (one3 T ok1086) (one3 T ok1087)))))
def planS1088 : Plan := ⟨3,1,0,[.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 true]⟩
private theorem ok1088 : planOK 6 g1088 planS1088 = true := by decide +kernel
def planS1089 : Plan := ⟨3,1,0,[.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]⟩
private theorem ok1089 : planOK 6 g1089 planS1089 = true := by decide +kernel
def planS1090 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 1 0 false]⟩
private theorem ok1090 : planOK 6 g1090 planS1090 = true := by decide +kernel
def planS1091 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok1091 : planOK 6 g1091 planS1091 = true := by decide +kernel
def planS1092 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 true]⟩
private theorem ok1092 : planOK 6 g1092 planS1092 = true := by decide +kernel
def planS1093 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 1 0 false]⟩
private theorem ok1093 : planOK 6 g1093 planS1093 = true := by decide +kernel
def planS1094 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 0 true]⟩
private theorem ok1094 : planOK 6 g1094 planS1094 = true := by decide +kernel
def planS1095 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 true]⟩
private theorem ok1095 : planOK 6 g1095 planS1095 = true := by decide +kernel
def planS1096 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1096 : planOK 6 g1096 planS1096 = true := by decide +kernel
def planS1097 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false]⟩
private theorem ok1097 : planOK 6 g1097 planS1097 = true := by decide +kernel
def planS1098 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 1 0 false]⟩
private theorem ok1098 : planOK 6 g1098 planS1098 = true := by decide +kernel
def planS1099 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok1099 : planOK 6 g1099 planS1099 = true := by decide +kernel
def planS1100 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 1 0 false]⟩
private theorem ok1100 : planOK 6 g1100 planS1100 = true := by decide +kernel
def planS1101 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok1101 : planOK 6 g1101 planS1101 = true := by decide +kernel
def planS1102 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1102 : planOK 6 g1102 planS1102 = true := by decide +kernel
def planS1103 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1103 : planOK 6 g1103 planS1103 = true := by decide +kernel
theorem sym1088 (T : Triangle) : part1088.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1096 (Book.pair 1092 (Book.pair 1090 (Book.pair 1089 (one3 T ok1088) (one3 T ok1089)) (Book.pair 1091 (one3 T ok1090) (one3 T ok1091))) (Book.pair 1094 (Book.pair 1093 (one3 T ok1092) (one3 T ok1093)) (Book.pair 1095 (one3 T ok1094) (one3 T ok1095)))) (Book.pair 1100 (Book.pair 1098 (Book.pair 1097 (one3 T ok1096) (one3 T ok1097)) (Book.pair 1099 (one3 T ok1098) (one3 T ok1099))) (Book.pair 1102 (Book.pair 1101 (one3 T ok1100) (one3 T ok1101)) (Book.pair 1103 (one3 T ok1102) (one3 T ok1103)))))
def planS1104 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1104 : planOK 6 g1104 planS1104 = true := by decide +kernel
def planS1105 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1105 : planOK 6 g1105 planS1105 = true := by decide +kernel
def planS1106 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1106 : planOK 6 g1106 planS1106 = true := by decide +kernel
def planS1107 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1107 : planOK 6 g1107 planS1107 = true := by decide +kernel
def planS1108 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 0 0 true]⟩
private theorem ok1108 : planOK 6 g1108 planS1108 = true := by decide +kernel
def planS1109 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1109 : planOK 6 g1109 planS1109 = true := by decide +kernel
def planS1110 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1110 : planOK 6 g1110 planS1110 = true := by decide +kernel
def planS1111 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 0 1 true]⟩
private theorem ok1111 : planOK 6 g1111 planS1111 = true := by decide +kernel
def planS1112 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 1 true]⟩
private theorem ok1112 : planOK 6 g1112 planS1112 = true := by decide +kernel
def planS1113 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1113 : planOK 6 g1113 planS1113 = true := by decide +kernel
def planS1114 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1114 : planOK 6 g1114 planS1114 = true := by decide +kernel
def planS1115 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1115 : planOK 6 g1115 planS1115 = true := by decide +kernel
def planS1116 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1116 : planOK 6 g1116 planS1116 = true := by decide +kernel
def planS1117 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1117 : planOK 6 g1117 planS1117 = true := by decide +kernel
def planS1118 : Plan := ⟨2,1,0,[.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true]⟩
private theorem ok1118 : planOK 6 g1118 planS1118 = true := by decide +kernel
def planS1119 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 0 0 true]⟩
private theorem ok1119 : planOK 6 g1119 planS1119 = true := by decide +kernel
theorem sym1104 (T : Triangle) : part1104.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1112 (Book.pair 1108 (Book.pair 1106 (Book.pair 1105 (one3 T ok1104) (one3 T ok1105)) (Book.pair 1107 (one3 T ok1106) (one3 T ok1107))) (Book.pair 1110 (Book.pair 1109 (one3 T ok1108) (one3 T ok1109)) (Book.pair 1111 (one3 T ok1110) (one3 T ok1111)))) (Book.pair 1116 (Book.pair 1114 (Book.pair 1113 (one3 T ok1112) (one3 T ok1113)) (Book.pair 1115 (one3 T ok1114) (one3 T ok1115))) (Book.pair 1118 (Book.pair 1117 (one3 T ok1116) (one3 T ok1117)) (Book.pair 1119 (one3 T ok1118) (one3 T ok1119)))))
def planS1120 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1120 : planOK 6 g1120 planS1120 = true := by decide +kernel
def planS1121 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1121 : planOK 6 g1121 planS1121 = true := by decide +kernel
def planS1122 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1122 : planOK 6 g1122 planS1122 = true := by decide +kernel
def planS1123 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1123 : planOK 6 g1123 planS1123 = true := by decide +kernel
def planS1124 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1124 : planOK 6 g1124 planS1124 = true := by decide +kernel
def planS1125 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 0 0 false]⟩
private theorem ok1125 : planOK 6 g1125 planS1125 = true := by decide +kernel
def planS1126 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 false]⟩
private theorem ok1126 : planOK 6 g1126 planS1126 = true := by decide +kernel
def planS1127 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1127 : planOK 6 g1127 planS1127 = true := by decide +kernel
def planS1128 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1128 : planOK 6 g1128 planS1128 = true := by decide +kernel
def planS1129 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1129 : planOK 6 g1129 planS1129 = true := by decide +kernel
def planS1130 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1130 : planOK 6 g1130 planS1130 = true := by decide +kernel
def planS1131 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1131 : planOK 6 g1131 planS1131 = true := by decide +kernel
def planS1132 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1132 : planOK 6 g1132 planS1132 = true := by decide +kernel
def planS1133 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1133 : planOK 6 g1133 planS1133 = true := by decide +kernel
def planS1134 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1134 : planOK 6 g1134 planS1134 = true := by decide +kernel
def planS1135 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1135 : planOK 6 g1135 planS1135 = true := by decide +kernel
theorem sym1120 (T : Triangle) : part1120.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1128 (Book.pair 1124 (Book.pair 1122 (Book.pair 1121 (one3 T ok1120) (one3 T ok1121)) (Book.pair 1123 (one3 T ok1122) (one3 T ok1123))) (Book.pair 1126 (Book.pair 1125 (one3 T ok1124) (one3 T ok1125)) (Book.pair 1127 (one3 T ok1126) (one3 T ok1127)))) (Book.pair 1132 (Book.pair 1130 (Book.pair 1129 (one3 T ok1128) (one3 T ok1129)) (Book.pair 1131 (one3 T ok1130) (one3 T ok1131))) (Book.pair 1134 (Book.pair 1133 (one3 T ok1132) (one3 T ok1133)) (Book.pair 1135 (one3 T ok1134) (one3 T ok1135)))))
def planS1136 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1136 : planOK 6 g1136 planS1136 = true := by decide +kernel
def planS1137 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1137 : planOK 6 g1137 planS1137 = true := by decide +kernel
def planS1138 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1138 : planOK 6 g1138 planS1138 = true := by decide +kernel
def planS1139 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1139 : planOK 6 g1139 planS1139 = true := by decide +kernel
def planS1140 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1140 : planOK 6 g1140 planS1140 = true := by decide +kernel
def planS1141 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1141 : planOK 6 g1141 planS1141 = true := by decide +kernel
def planS1142 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1142 : planOK 6 g1142 planS1142 = true := by decide +kernel
def planS1143 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1143 : planOK 6 g1143 planS1143 = true := by decide +kernel
def planS1144 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1144 : planOK 6 g1144 planS1144 = true := by decide +kernel
def planS1145 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1145 : planOK 6 g1145 planS1145 = true := by decide +kernel
def planS1146 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1146 : planOK 6 g1146 planS1146 = true := by decide +kernel
def planS1147 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1147 : planOK 6 g1147 planS1147 = true := by decide +kernel
def planS1148 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1148 : planOK 6 g1148 planS1148 = true := by decide +kernel
def planS1149 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1149 : planOK 6 g1149 planS1149 = true := by decide +kernel
def planS1150 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1150 : planOK 6 g1150 planS1150 = true := by decide +kernel
def planS1151 : Plan := ⟨1,1,0,[.root,.stem 1 0,.stem 0 0,.aux 1 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok1151 : planOK 6 g1151 planS1151 = true := by decide +kernel
theorem sym1136 (T : Triangle) : part1136.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1144 (Book.pair 1140 (Book.pair 1138 (Book.pair 1137 (one3 T ok1136) (one3 T ok1137)) (Book.pair 1139 (one3 T ok1138) (one3 T ok1139))) (Book.pair 1142 (Book.pair 1141 (one3 T ok1140) (one3 T ok1141)) (Book.pair 1143 (one3 T ok1142) (one3 T ok1143)))) (Book.pair 1148 (Book.pair 1146 (Book.pair 1145 (one3 T ok1144) (one3 T ok1145)) (Book.pair 1147 (one3 T ok1146) (one3 T ok1147))) (Book.pair 1150 (Book.pair 1149 (one3 T ok1148) (one3 T ok1149)) (Book.pair 1151 (one3 T ok1150) (one3 T ok1151)))))

end MelissenBridge.Graphs.C6
