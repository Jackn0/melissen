import Six.Tab6.Symbols
import Six.Tab6.Exhaustive
import Six.Tab6.Cell1536
import Six.Tab6.Cell1552
import Six.Tab6.Cell1568
import Six.Tab6.Cell1584
import Six.Tab6.Cell1600
import Six.Tab6.Cell1616
import Six.Tab6.Cell1632
import Six.Tab6.Cell1648
import Six.Tab6.Cell1664
import Six.Tab6.Cell1680
import Six.Tab6.Cell1696
import Six.Tab6.Cell1712
import Six.Tab6.Cell1728
import Six.Tab6.Cell1744
import Six.Tab6.Cell1760
import Six.Tab6.Cell1776
import Six.Tab6.Cell1792
import Six.Tab6.Cell1808
import Six.Tab6.Cell1824
import Six.Tab6.Cell1840
import Six.Tab6.Cell1856
import Six.Tab6.Cell1872
import Six.Tab6.Cell1888
import Six.Tab6.Cell1904
import Six.Tab6.Cell1905
import Six.Tab6.Cell1921
import Six.Tab6.Cell1937
import Six.Tab6.Cell1953
import Six.Tab6.Cell1969
import Six.Tab6.Cell1985
import Six.Tab6.Cell2001
import Six.Tab6.Cell2017
import Six.Tab6.Cell2033
import Six.Tab6.Cell2049
import Six.Tab6.Cell2065
import Six.Tab6.Cell2081
import Six.Tab6.Cell2097
import Six.Tab6.Cell2113
import Six.Tab6.Cell2129
import Six.Tab6.Cell2145
import Six.Tab6.Cell2161
import Six.Tab6.Cell2177
import Six.Tab6.Cell2193
import Six.Tab6.Cell2209
import Six.Tab6.Cell2225
import Six.Tab6.Cell2241
import Six.Tab6.Cell2257
import Six.Tab6.Cell2273
import Six.Tab6.Cell2289
import Six.Tab6.Cell2305
import Six.Tab6.Cell2321
import Six.Tab6.Cell2337
import Six.Tab6.Cell2353
import Six.Tab6.Cell2369
import Six.Tab6.Cell2385
import Six.Tab6.Cell2401
import Six.Tab6.Cell2417
import Six.Tab6.Cell2433
import Six.Tab6.Cell2449
import Six.Tab6.Cell2465
import Six.Tab6.Cell2481
import Six.Tab6.Cell2497
import Six.Tab6.Cell2513
import Six.Tab6.Cell2529

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C6
open Malfatti Coding Coding.Tab6
open MelissenBridge.Cells MelissenBridge.Model
theorem section1_valid {T : Triangle} (o : Sorted T) : section1.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1728 (Book.pair 1632 (Book.pair 1584 (Book.pair 1552 (boxes1536 o) (Book.pair 1568 (boxes1552 o) (boxes1568 o))) (Book.pair 1600 (boxes1584 o) (Book.pair 1616 (boxes1600 o) (boxes1616 o)))) (Book.pair 1680 (Book.pair 1648 (boxes1632 o) (Book.pair 1664 (boxes1648 o) (boxes1664 o))) (Book.pair 1696 (boxes1680 o) (Book.pair 1712 (boxes1696 o) (boxes1712 o))))) (Book.pair 1824 (Book.pair 1776 (Book.pair 1744 (boxes1728 o) (Book.pair 1760 (boxes1744 o) (boxes1760 o))) (Book.pair 1792 (boxes1776 o) (Book.pair 1808 (boxes1792 o) (boxes1808 o)))) (Book.pair 1872 (Book.pair 1840 (boxes1824 o) (Book.pair 1856 (boxes1840 o) (boxes1856 o))) (Book.pair 1888 (boxes1872 o) (Book.pair 1904 (boxes1888 o) (boxes1904 o))))))

theorem section2_valid {T : Triangle} (o : Sorted T) : section2.done (Solved 6 T (goal T 6)) :=
  (Book.pair 2225 (Book.pair 2065 (Book.pair 1985 (Book.pair 1937 (Book.pair 1921 (boxes1905 o) (boxes1921 o)) (Book.pair 1953 (boxes1937 o) (Book.pair 1969 (boxes1953 o) (boxes1969 o)))) (Book.pair 2017 (Book.pair 2001 (boxes1985 o) (boxes2001 o)) (Book.pair 2033 (boxes2017 o) (Book.pair 2049 (boxes2033 o) (boxes2049 o))))) (Book.pair 2145 (Book.pair 2097 (Book.pair 2081 (boxes2065 o) (boxes2081 o)) (Book.pair 2113 (boxes2097 o) (Book.pair 2129 (boxes2113 o) (boxes2129 o)))) (Book.pair 2177 (Book.pair 2161 (boxes2145 o) (boxes2161 o)) (Book.pair 2193 (boxes2177 o) (Book.pair 2209 (boxes2193 o) (boxes2209 o)))))) (Book.pair 2385 (Book.pair 2305 (Book.pair 2257 (Book.pair 2241 (boxes2225 o) (boxes2241 o)) (Book.pair 2273 (boxes2257 o) (Book.pair 2289 (boxes2273 o) (boxes2289 o)))) (Book.pair 2337 (Book.pair 2321 (boxes2305 o) (boxes2321 o)) (Book.pair 2353 (boxes2337 o) (Book.pair 2369 (boxes2353 o) (boxes2369 o))))) (Book.pair 2465 (Book.pair 2417 (Book.pair 2401 (boxes2385 o) (boxes2401 o)) (Book.pair 2433 (boxes2417 o) (Book.pair 2449 (boxes2433 o) (boxes2449 o)))) (Book.pair 2497 (Book.pair 2481 (boxes2465 o) (boxes2481 o)) (Book.pair 2513 (boxes2497 o) (Book.pair 2529 (boxes2513 o) (boxes2529 o)))))))

theorem solutions {T : Triangle} (o : Sorted T) : book.done (Solved 6 T (goal T 6)) :=
  assembled (symbols T) (section1_valid o) (section2_valid o)

theorem sorted_upper {T : Triangle} (o : Sorted T) (P : Packing T 6) (opt : P.RigidOptimal) :
    P.area ≤ goal T 6 := exhaustive (solutions o) P opt

end MelissenBridge.Graphs.C6
