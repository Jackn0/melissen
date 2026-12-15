import T.Bills
import T.Tab7.Book

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C7
open Malfatti Coding Coding.Tab7
open MelissenBridge.Model MelissenBridge.Further
private def label192 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 2 2 false,.aux 1 0 false]
private def right192 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok192 : backed 7 g192 label192 right192 = true := by decide +kernel
private def label193 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private def right193 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok193 : backed 7 g193 label193 right193 = true := by decide +kernel
private def label194 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 1 false,.aux 1 0 false]
private def right194 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok194 : backed 7 g194 label194 right194 = true := by decide +kernel
private def label195 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 false]
private def right195 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok195 : backed 7 g195 label195 right195 = true := by decide +kernel
private def label196 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 2 2 false,.aux 2 2 false]
private def right196 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok196 : backed 7 g196 label196 right196 = true := by decide +kernel
private def label197 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true]
private def right197 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok197 : backed 7 g197 label197 right197 = true := by decide +kernel
private def label198 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 1 false,.aux 2 1 false]
private def right198 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok198 : backed 7 g198 label198 right198 = true := by decide +kernel
private def label199 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false]
private def right199 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok199 : backed 7 g199 label199 right199 = true := by decide +kernel
private def label200 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0]
private def right200 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0]
private theorem ok200 : backed 7 g200 label200 right200 = true := by decide +kernel
private def label201 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 true]
private def right201 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 true]
private theorem ok201 : backed 7 g201 label201 right201 = true := by decide +kernel
private def label202 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 1 true]
private def right202 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 true]
private theorem ok202 : backed 7 g202 label202 right202 = true := by decide +kernel
private def label203 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.stem 0 0]
private def right203 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.stem 0 0]
private theorem ok203 : backed 7 g203 label203 right203 = true := by decide +kernel
private def label204 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0]
private def right204 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0]
private theorem ok204 : backed 7 g204 label204 right204 = true := by decide +kernel
private def label205 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 1 false,.stem 0 0]
private def right205 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.stem 0 0]
private theorem ok205 : backed 7 g205 label205 right205 = true := by decide +kernel
private def label206 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0]
private def right206 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0]
private theorem ok206 : backed 7 g206 label206 right206 = true := by decide +kernel
private def label207 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 2 0 true]
private def right207 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok207 : backed 7 g207 label207 right207 = true := by decide +kernel
theorem sym192 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part192.done (Solved 7 T B) :=
  (Book.pair 200 (Book.pair 196 (Book.pair 194 (Book.pair 193 (by_marks (by decide) h ok192) (by_marks (by decide) h ok193)) (Book.pair 195 (by_marks (by decide) h ok194) (by_marks (by decide) h ok195))) (Book.pair 198 (Book.pair 197 (by_marks (by decide) h ok196) (by_marks (by decide) h ok197)) (Book.pair 199 (by_marks (by decide) h ok198) (by_marks (by decide) h ok199)))) (Book.pair 204 (Book.pair 202 (Book.pair 201 (by_marks (by decide) h ok200) (by_marks (by decide) h ok201)) (Book.pair 203 (by_marks (by decide) h ok202) (by_marks (by decide) h ok203))) (Book.pair 206 (Book.pair 205 (by_marks (by decide) h ok204) (by_marks (by decide) h ok205)) (Book.pair 207 (by_marks (by decide) h ok206) (by_marks (by decide) h ok207)))))
private def label208 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true]
private def right208 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true]
private theorem ok208 : backed 7 g208 label208 right208 = true := by decide +kernel
private def label209 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 2 1 true]
private def right209 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok209 : backed 7 g209 label209 right209 = true := by decide +kernel
private def label210 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 1 true]
private def right210 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true]
private theorem ok210 : backed 7 g210 label210 right210 = true := by decide +kernel
private def label211 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 1 false,.aux 2 0 true]
private def right211 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok211 : backed 7 g211 label211 right211 = true := by decide +kernel
private def label212 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 2 0 true]
private def right212 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true]
private theorem ok212 : backed 7 g212 label212 right212 = true := by decide +kernel
private def label213 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 1 false,.aux 2 1 true]
private def right213 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok213 : backed 7 g213 label213 right213 = true := by decide +kernel
private def label214 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 2 1 true]
private def right214 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true]
private theorem ok214 : backed 7 g214 label214 right214 = true := by decide +kernel
private def label215 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 1 false,.aux 2 1 false,.stem 0 0]
private def right215 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0]
private theorem ok215 : backed 7 g215 label215 right215 = true := by decide +kernel
private def label216 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.stem 0 0]
private def right216 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.stem 0 0]
private theorem ok216 : backed 7 g216 label216 right216 = true := by decide +kernel
private def label217 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0]
private def right217 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0]
private theorem ok217 : backed 7 g217 label217 right217 = true := by decide +kernel
private def label218 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0]
private def right218 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0]
private theorem ok218 : backed 7 g218 label218 right218 = true := by decide +kernel
private def label219 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 1 false,.stem 0 0]
private def right219 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0]
private theorem ok219 : backed 7 g219 label219 right219 = true := by decide +kernel
private def label220 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 1 false,.stem 0 0]
private def right220 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.stem 0 0]
private theorem ok220 : backed 7 g220 label220 right220 = true := by decide +kernel
private def label221 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0]
private def right221 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0]
private theorem ok221 : backed 7 g221 label221 right221 = true := by decide +kernel
private def label222 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0]
private def right222 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0]
private theorem ok222 : backed 7 g222 label222 right222 = true := by decide +kernel
private def label223 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 false,.aux 2 1 false,.stem 0 0]
private def right223 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0]
private theorem ok223 : backed 7 g223 label223 right223 = true := by decide +kernel
theorem sym208 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part208.done (Solved 7 T B) :=
  (Book.pair 216 (Book.pair 212 (Book.pair 210 (Book.pair 209 (by_marks (by decide) h ok208) (by_marks (by decide) h ok209)) (Book.pair 211 (by_marks (by decide) h ok210) (by_marks (by decide) h ok211))) (Book.pair 214 (Book.pair 213 (by_marks (by decide) h ok212) (by_marks (by decide) h ok213)) (Book.pair 215 (by_marks (by decide) h ok214) (by_marks (by decide) h ok215)))) (Book.pair 220 (Book.pair 218 (Book.pair 217 (by_marks (by decide) h ok216) (by_marks (by decide) h ok217)) (Book.pair 219 (by_marks (by decide) h ok218) (by_marks (by decide) h ok219))) (Book.pair 222 (Book.pair 221 (by_marks (by decide) h ok220) (by_marks (by decide) h ok221)) (Book.pair 223 (by_marks (by decide) h ok222) (by_marks (by decide) h ok223)))))
private def label224 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.aux 2 0 true]
private def right224 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 2 0 false]
private theorem ok224 : backed 7 g224 label224 right224 = true := by decide +kernel
private def label225 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 2 0 true]
private def right225 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 2 0 true]
private theorem ok225 : backed 7 g225 label225 right225 = true := by decide +kernel
private def label226 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.aux 2 1 true]
private def right226 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 2 0 false]
private theorem ok226 : backed 7 g226 label226 right226 = true := by decide +kernel
private def label227 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 2 1 true]
private def right227 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 2 0 true]
private theorem ok227 : backed 7 g227 label227 right227 = true := by decide +kernel
private def label228 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 1 false,.aux 2 0 true]
private def right228 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok228 : backed 7 g228 label228 right228 = true := by decide +kernel
private def label229 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 1 false,.aux 2 1 true]
private def right229 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok229 : backed 7 g229 label229 right229 = true := by decide +kernel
private def label230 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 2 0 true]
private def right230 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 2 0 true]
private theorem ok230 : backed 7 g230 label230 right230 = true := by decide +kernel
private def label231 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 2 1 true]
private def right231 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 2 0 true]
private theorem ok231 : backed 7 g231 label231 right231 = true := by decide +kernel
private def label232 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 false]
private def right232 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true]
private theorem ok232 : backed 7 g232 label232 right232 = true := by decide +kernel
private def label233 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 false]
private def right233 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true]
private theorem ok233 : backed 7 g233 label233 right233 = true := by decide +kernel
private def label234 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 false]
private def right234 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true]
private theorem ok234 : backed 7 g234 label234 right234 = true := by decide +kernel
private def label235 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 0 false]
private def right235 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok235 : backed 7 g235 label235 right235 = true := by decide +kernel
private def label236 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private def right236 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok236 : backed 7 g236 label236 right236 = true := by decide +kernel
private def label237 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 1 false]
private def right237 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok237 : backed 7 g237 label237 right237 = true := by decide +kernel
private def label238 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 false]
private def right238 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok238 : backed 7 g238 label238 right238 = true := by decide +kernel
private def label239 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 1 false,.aux 1 0 false]
private def right239 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok239 : backed 7 g239 label239 right239 = true := by decide +kernel
theorem sym224 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part224.done (Solved 7 T B) :=
  (Book.pair 232 (Book.pair 228 (Book.pair 226 (Book.pair 225 (by_marks (by decide) h ok224) (by_marks (by decide) h ok225)) (Book.pair 227 (by_marks (by decide) h ok226) (by_marks (by decide) h ok227))) (Book.pair 230 (Book.pair 229 (by_marks (by decide) h ok228) (by_marks (by decide) h ok229)) (Book.pair 231 (by_marks (by decide) h ok230) (by_marks (by decide) h ok231)))) (Book.pair 236 (Book.pair 234 (Book.pair 233 (by_marks (by decide) h ok232) (by_marks (by decide) h ok233)) (Book.pair 235 (by_marks (by decide) h ok234) (by_marks (by decide) h ok235))) (Book.pair 238 (Book.pair 237 (by_marks (by decide) h ok236) (by_marks (by decide) h ok237)) (Book.pair 239 (by_marks (by decide) h ok238) (by_marks (by decide) h ok239)))))
private def label240 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 0 false]
private def right240 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok240 : backed 7 g240 label240 right240 = true := by decide +kernel
private def label241 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 1 false,.aux 1 1 false]
private def right241 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok241 : backed 7 g241 label241 right241 = true := by decide +kernel
private def label242 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 false]
private def right242 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok242 : backed 7 g242 label242 right242 = true := by decide +kernel
private def label243 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 2 0 false]
private def right243 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok243 : backed 7 g243 label243 right243 = true := by decide +kernel
private def label244 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true]
private def right244 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok244 : backed 7 g244 label244 right244 = true := by decide +kernel
private def label245 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 1 false,.aux 2 1 false]
private def right245 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok245 : backed 7 g245 label245 right245 = true := by decide +kernel
private def label246 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true]
private def right246 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok246 : backed 7 g246 label246 right246 = true := by decide +kernel
private def label247 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 1 false,.aux 2 1 false,.aux 1 0 false]
private def right247 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok247 : backed 7 g247 label247 right247 = true := by decide +kernel
private def label248 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.aux 1 0 false]
private def right248 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok248 : backed 7 g248 label248 right248 = true := by decide +kernel
private def label249 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.aux 1 0 false]
private def right249 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok249 : backed 7 g249 label249 right249 = true := by decide +kernel
private def label250 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 1 false,.aux 1 0 false]
private def right250 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok250 : backed 7 g250 label250 right250 = true := by decide +kernel
private def label251 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 1 false,.aux 1 0 false]
private def right251 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 1 0 false]
private theorem ok251 : backed 7 g251 label251 right251 = true := by decide +kernel
private def label252 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.aux 1 0 false]
private def right252 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok252 : backed 7 g252 label252 right252 = true := by decide +kernel
private def label253 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 false,.aux 2 1 false,.aux 1 0 false]
private def right253 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok253 : backed 7 g253 label253 right253 = true := by decide +kernel
private def label254 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.aux 1 0 true]
private def right254 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok254 : backed 7 g254 label254 right254 = true := by decide +kernel
private def label255 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 false,.aux 2 0 false]
private def right255 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok255 : backed 7 g255 label255 right255 = true := by decide +kernel
theorem sym240 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part240.done (Solved 7 T B) :=
  (Book.pair 248 (Book.pair 244 (Book.pair 242 (Book.pair 241 (by_marks (by decide) h ok240) (by_marks (by decide) h ok241)) (Book.pair 243 (by_marks (by decide) h ok242) (by_marks (by decide) h ok243))) (Book.pair 246 (Book.pair 245 (by_marks (by decide) h ok244) (by_marks (by decide) h ok245)) (Book.pair 247 (by_marks (by decide) h ok246) (by_marks (by decide) h ok247)))) (Book.pair 252 (Book.pair 250 (Book.pair 249 (by_marks (by decide) h ok248) (by_marks (by decide) h ok249)) (Book.pair 251 (by_marks (by decide) h ok250) (by_marks (by decide) h ok251))) (Book.pair 254 (Book.pair 253 (by_marks (by decide) h ok252) (by_marks (by decide) h ok253)) (Book.pair 255 (by_marks (by decide) h ok254) (by_marks (by decide) h ok255)))))
private def label256 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 1 false,.aux 2 1 false]
private def right256 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok256 : backed 7 g256 label256 right256 = true := by decide +kernel
private def label257 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 false,.aux 1 0 true,.aux 1 0 true]
private def right257 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok257 : backed 7 g257 label257 right257 = true := by decide +kernel
private def label258 : List Mark := [.root,.stem 2 0,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 0]
private def right258 : List Mark := [.root,.stem 2 0,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 0]
private theorem ok258 : backed 7 g258 label258 right258 = true := by decide +kernel
private def label259 : List Mark := [.root,.stem 2 0,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 2 0 true]
private def right259 : List Mark := [.root,.stem 2 0,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 2 0 true]
private theorem ok259 : backed 7 g259 label259 right259 = true := by decide +kernel
private def label260 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true,.stem 0 0]
private def right260 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.stem 0 0]
private theorem ok260 : backed 7 g260 label260 right260 = true := by decide +kernel
private def label261 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 false,.stem 0 0]
private def right261 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 true,.stem 0 0]
private theorem ok261 : backed 7 g261 label261 right261 = true := by decide +kernel
private def label262 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true,.stem 0 0]
private def right262 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.stem 0 0]
private theorem ok262 : backed 7 g262 label262 right262 = true := by decide +kernel
private def label263 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0]
private def right263 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0]
private theorem ok263 : backed 7 g263 label263 right263 = true := by decide +kernel
private def label264 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true,.aux 2 0 true]
private def right264 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 2 0 true]
private theorem ok264 : backed 7 g264 label264 right264 = true := by decide +kernel
private def label265 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 false,.aux 2 0 true]
private def right265 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok265 : backed 7 g265 label265 right265 = true := by decide +kernel
private def label266 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 2 0 true]
private def right266 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 2 0 true]
private theorem ok266 : backed 7 g266 label266 right266 = true := by decide +kernel
private def label267 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true]
private def right267 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true]
private theorem ok267 : backed 7 g267 label267 right267 = true := by decide +kernel
private def label268 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 true,.stem 0 0]
private def right268 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false,.stem 0 0]
private theorem ok268 : backed 7 g268 label268 right268 = true := by decide +kernel
private def label269 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.stem 0 0]
private def right269 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.stem 0 0]
private theorem ok269 : backed 7 g269 label269 right269 = true := by decide +kernel
private def label270 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0]
private def right270 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0]
private theorem ok270 : backed 7 g270 label270 right270 = true := by decide +kernel
private def label271 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0]
private def right271 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0]
private theorem ok271 : backed 7 g271 label271 right271 = true := by decide +kernel
theorem sym256 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part256.done (Solved 7 T B) :=
  (Book.pair 264 (Book.pair 260 (Book.pair 258 (Book.pair 257 (by_marks (by decide) h ok256) (by_marks (by decide) h ok257)) (Book.pair 259 (by_marks (by decide) h ok258) (by_marks (by decide) h ok259))) (Book.pair 262 (Book.pair 261 (by_marks (by decide) h ok260) (by_marks (by decide) h ok261)) (Book.pair 263 (by_marks (by decide) h ok262) (by_marks (by decide) h ok263)))) (Book.pair 268 (Book.pair 266 (Book.pair 265 (by_marks (by decide) h ok264) (by_marks (by decide) h ok265)) (Book.pair 267 (by_marks (by decide) h ok266) (by_marks (by decide) h ok267))) (Book.pair 270 (Book.pair 269 (by_marks (by decide) h ok268) (by_marks (by decide) h ok269)) (Book.pair 271 (by_marks (by decide) h ok270) (by_marks (by decide) h ok271)))))
private def label272 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 1 true,.stem 0 0]
private def right272 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.stem 0 0]
private theorem ok272 : backed 7 g272 label272 right272 = true := by decide +kernel
private def label273 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 true,.stem 0 0]
private def right273 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0]
private theorem ok273 : backed 7 g273 label273 right273 = true := by decide +kernel
private def label274 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0]
private def right274 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0]
private theorem ok274 : backed 7 g274 label274 right274 = true := by decide +kernel
private def label275 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0]
private def right275 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0]
private theorem ok275 : backed 7 g275 label275 right275 = true := by decide +kernel
private def label276 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true,.stem 0 0]
private def right276 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0]
private theorem ok276 : backed 7 g276 label276 right276 = true := by decide +kernel
private def label277 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 true,.aux 2 0 true]
private def right277 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false,.aux 2 0 true]
private theorem ok277 : backed 7 g277 label277 right277 = true := by decide +kernel
private def label278 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.aux 2 0 true]
private def right278 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 2 0 false]
private theorem ok278 : backed 7 g278 label278 right278 = true := by decide +kernel
private def label279 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 2 0 true]
private def right279 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 2 0 true]
private theorem ok279 : backed 7 g279 label279 right279 = true := by decide +kernel
private def label280 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 1 true,.aux 2 0 true]
private def right280 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 2 0 false]
private theorem ok280 : backed 7 g280 label280 right280 = true := by decide +kernel
private def label281 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 true,.aux 2 0 true]
private def right281 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 2 0 true]
private theorem ok281 : backed 7 g281 label281 right281 = true := by decide +kernel
private def label282 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 2 0 true]
private def right282 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 2 0 true]
private theorem ok282 : backed 7 g282 label282 right282 = true := by decide +kernel
private def label283 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true,.aux 2 0 true]
private def right283 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 2 0 true]
private theorem ok283 : backed 7 g283 label283 right283 = true := by decide +kernel
private def label284 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.aux 1 0 true,.stem 0 0]
private def right284 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false,.stem 0 0]
private theorem ok284 : backed 7 g284 label284 right284 = true := by decide +kernel
private def label285 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 false,.aux 2 0 false,.stem 0 0]
private def right285 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false,.stem 0 0]
private theorem ok285 : backed 7 g285 label285 right285 = true := by decide +kernel
private def label286 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.aux 1 0 true,.stem 0 0]
private def right286 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false,.stem 0 0]
private theorem ok286 : backed 7 g286 label286 right286 = true := by decide +kernel
private def label287 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 false,.aux 2 0 false,.stem 0 0]
private def right287 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false,.stem 0 0]
private theorem ok287 : backed 7 g287 label287 right287 = true := by decide +kernel
theorem sym272 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part272.done (Solved 7 T B) :=
  (Book.pair 280 (Book.pair 276 (Book.pair 274 (Book.pair 273 (by_marks (by decide) h ok272) (by_marks (by decide) h ok273)) (Book.pair 275 (by_marks (by decide) h ok274) (by_marks (by decide) h ok275))) (Book.pair 278 (Book.pair 277 (by_marks (by decide) h ok276) (by_marks (by decide) h ok277)) (Book.pair 279 (by_marks (by decide) h ok278) (by_marks (by decide) h ok279)))) (Book.pair 284 (Book.pair 282 (Book.pair 281 (by_marks (by decide) h ok280) (by_marks (by decide) h ok281)) (Book.pair 283 (by_marks (by decide) h ok282) (by_marks (by decide) h ok283))) (Book.pair 286 (Book.pair 285 (by_marks (by decide) h ok284) (by_marks (by decide) h ok285)) (Book.pair 287 (by_marks (by decide) h ok286) (by_marks (by decide) h ok287)))))
private def label288 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 3 false]
private def right288 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 0 true]
private theorem ok288 : backed 7 g288 label288 right288 = true := by decide +kernel
private def label289 : List Mark := [.root,.stem 2 0,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 false]
private def right289 : List Mark := [.root,.stem 2 0,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true]
private theorem ok289 : backed 7 g289 label289 right289 = true := by decide +kernel
private def label290 : List Mark := [.root,.stem 2 0,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 false]
private def right290 : List Mark := [.root,.stem 2 0,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true]
private theorem ok290 : backed 7 g290 label290 right290 = true := by decide +kernel
private def label291 : List Mark := [.root,.stem 2 0,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 false]
private def right291 : List Mark := [.root,.stem 2 0,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true]
private theorem ok291 : backed 7 g291 label291 right291 = true := by decide +kernel
private def label292 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 2 0 false,.aux 1 2 false]
private def right292 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 2 0 true,.aux 1 0 true]
private theorem ok292 : backed 7 g292 label292 right292 = true := by decide +kernel
private def label293 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true,.aux 1 2 false]
private def right293 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok293 : backed 7 g293 label293 right293 = true := by decide +kernel
private def label294 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 false,.aux 1 1 false]
private def right294 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 true,.aux 1 0 true]
private theorem ok294 : backed 7 g294 label294 right294 = true := by decide +kernel
private def label295 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 2 false]
private def right295 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok295 : backed 7 g295 label295 right295 = true := by decide +kernel
private def label296 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 2 true,.aux 1 0 false]
private def right296 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok296 : backed 7 g296 label296 right296 = true := by decide +kernel
private def label297 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 2 true,.aux 1 1 false]
private def right297 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok297 : backed 7 g297 label297 right297 = true := by decide +kernel
private def label298 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 2 false]
private def right298 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok298 : backed 7 g298 label298 right298 = true := by decide +kernel
private def label299 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 false]
private def right299 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok299 : backed 7 g299 label299 right299 = true := by decide +kernel
private def label300 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 0 false]
private def right300 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok300 : backed 7 g300 label300 right300 = true := by decide +kernel
private def label301 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private def right301 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok301 : backed 7 g301 label301 right301 = true := by decide +kernel
private def label302 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 false]
private def right302 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok302 : backed 7 g302 label302 right302 = true := by decide +kernel
private def label303 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 0 false]
private def right303 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok303 : backed 7 g303 label303 right303 = true := by decide +kernel
theorem sym288 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part288.done (Solved 7 T B) :=
  (Book.pair 296 (Book.pair 292 (Book.pair 290 (Book.pair 289 (by_marks (by decide) h ok288) (by_marks (by decide) h ok289)) (Book.pair 291 (by_marks (by decide) h ok290) (by_marks (by decide) h ok291))) (Book.pair 294 (Book.pair 293 (by_marks (by decide) h ok292) (by_marks (by decide) h ok293)) (Book.pair 295 (by_marks (by decide) h ok294) (by_marks (by decide) h ok295)))) (Book.pair 300 (Book.pair 298 (Book.pair 297 (by_marks (by decide) h ok296) (by_marks (by decide) h ok297)) (Book.pair 299 (by_marks (by decide) h ok298) (by_marks (by decide) h ok299))) (Book.pair 302 (Book.pair 301 (by_marks (by decide) h ok300) (by_marks (by decide) h ok301)) (Book.pair 303 (by_marks (by decide) h ok302) (by_marks (by decide) h ok303)))))
private def label304 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true,.aux 1 2 true]
private def right304 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok304 : backed 7 g304 label304 right304 = true := by decide +kernel
private def label305 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 false,.aux 2 0 false]
private def right305 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok305 : backed 7 g305 label305 right305 = true := by decide +kernel
private def label306 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 true]
private def right306 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok306 : backed 7 g306 label306 right306 = true := by decide +kernel
private def label307 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true]
private def right307 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok307 : backed 7 g307 label307 right307 = true := by decide +kernel
private def label308 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.aux 1 0 false]
private def right308 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok308 : backed 7 g308 label308 right308 = true := by decide +kernel
private def label309 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.aux 1 0 false]
private def right309 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok309 : backed 7 g309 label309 right309 = true := by decide +kernel
private def label310 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.aux 1 1 false]
private def right310 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok310 : backed 7 g310 label310 right310 = true := by decide +kernel
private def label311 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.aux 1 1 false]
private def right311 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok311 : backed 7 g311 label311 right311 = true := by decide +kernel
private def label312 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 1 true,.aux 1 0 false]
private def right312 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok312 : backed 7 g312 label312 right312 = true := by decide +kernel
private def label313 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 1 true,.aux 1 1 false]
private def right313 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok313 : backed 7 g313 label313 right313 = true := by decide +kernel
private def label314 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.aux 1 0 false]
private def right314 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok314 : backed 7 g314 label314 right314 = true := by decide +kernel
private def label315 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.aux 1 1 false]
private def right315 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok315 : backed 7 g315 label315 right315 = true := by decide +kernel
private def label316 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.aux 1 0 true]
private def right316 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok316 : backed 7 g316 label316 right316 = true := by decide +kernel
private def label317 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 false,.aux 2 0 false]
private def right317 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok317 : backed 7 g317 label317 right317 = true := by decide +kernel
private def label318 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 1 1 true,.aux 1 1 true]
private def right318 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok318 : backed 7 g318 label318 right318 = true := by decide +kernel
private def label319 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 2 0 false,.aux 2 0 false]
private def right319 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok319 : backed 7 g319 label319 right319 = true := by decide +kernel
theorem sym304 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part304.done (Solved 7 T B) :=
  (Book.pair 312 (Book.pair 308 (Book.pair 306 (Book.pair 305 (by_marks (by decide) h ok304) (by_marks (by decide) h ok305)) (Book.pair 307 (by_marks (by decide) h ok306) (by_marks (by decide) h ok307))) (Book.pair 310 (Book.pair 309 (by_marks (by decide) h ok308) (by_marks (by decide) h ok309)) (Book.pair 311 (by_marks (by decide) h ok310) (by_marks (by decide) h ok311)))) (Book.pair 316 (Book.pair 314 (Book.pair 313 (by_marks (by decide) h ok312) (by_marks (by decide) h ok313)) (Book.pair 315 (by_marks (by decide) h ok314) (by_marks (by decide) h ok315))) (Book.pair 318 (Book.pair 317 (by_marks (by decide) h ok316) (by_marks (by decide) h ok317)) (Book.pair 319 (by_marks (by decide) h ok318) (by_marks (by decide) h ok319)))))
private def label320 : List Mark := [.root,.stem 1 4,.stem 1 0,.stem 1 3,.stem 1 1,.stem 1 2,.stem 0 0]
private def right320 : List Mark := [.root,.stem 1 4,.stem 1 0,.stem 1 3,.stem 1 1,.stem 1 2,.stem 0 0]
private theorem ok320 : backed 7 g320 label320 right320 = true := by decide +kernel
private def label321 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 3 true,.stem 0 0]
private def right321 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 0 true,.stem 0 0]
private theorem ok321 : backed 7 g321 label321 right321 = true := by decide +kernel
private def label322 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true,.stem 0 0]
private def right322 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.stem 0 0]
private theorem ok322 : backed 7 g322 label322 right322 = true := by decide +kernel
private def label323 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true,.stem 0 0]
private def right323 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.stem 0 0]
private theorem ok323 : backed 7 g323 label323 right323 = true := by decide +kernel
private def label324 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0]
private def right324 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0]
private theorem ok324 : backed 7 g324 label324 right324 = true := by decide +kernel
private def label325 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 2,.aux 1 2 true,.aux 1 2 true,.stem 0 0]
private def right325 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 2,.aux 1 0 true,.aux 1 0 false,.stem 0 0]
private theorem ok325 : backed 7 g325 label325 right325 = true := by decide +kernel
private def label326 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true,.aux 1 2 true,.stem 0 0]
private def right326 : List Mark := [.root,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false,.stem 0 0]
private theorem ok326 : backed 7 g326 label326 right326 = true := by decide +kernel
private def label327 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 2 true,.stem 0 0]
private def right327 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false,.stem 0 0]
private theorem ok327 : backed 7 g327 label327 right327 = true := by decide +kernel
private def label328 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 2 true,.aux 1 1 true,.stem 0 0]
private def right328 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false,.stem 0 0]
private theorem ok328 : backed 7 g328 label328 right328 = true := by decide +kernel
private def label329 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 true,.stem 0 0]
private def right329 : List Mark := [.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false,.stem 0 0]
private theorem ok329 : backed 7 g329 label329 right329 = true := by decide +kernel
private def label330 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0]
private def right330 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0]
private theorem ok330 : backed 7 g330 label330 right330 = true := by decide +kernel
private def label331 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 true,.stem 0 0]
private def right331 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0]
private theorem ok331 : backed 7 g331 label331 right331 = true := by decide +kernel
private def label332 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0]
private def right332 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0]
private theorem ok332 : backed 7 g332 label332 right332 = true := by decide +kernel
private def label333 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true,.stem 0 0]
private def right333 : List Mark := [.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0]
private theorem ok333 : backed 7 g333 label333 right333 = true := by decide +kernel
private def label334 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 2,.stem 1 4,.stem 1 3,.aux 1 4 false]
private def right334 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 2,.stem 1 4,.stem 1 3,.aux 1 0 true]
private theorem ok334 : backed 7 g334 label334 right334 = true := by decide +kernel
private def label335 : List Mark := [.root,.stem 1 4,.stem 1 0,.stem 1 3,.stem 1 1,.stem 1 2,.aux 1 2 false]
private def right335 : List Mark := [.root,.stem 1 4,.stem 1 0,.stem 1 3,.stem 1 1,.stem 1 2,.aux 1 0 true]
private theorem ok335 : backed 7 g335 label335 right335 = true := by decide +kernel
theorem sym320 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part320.done (Solved 7 T B) :=
  (Book.pair 328 (Book.pair 324 (Book.pair 322 (Book.pair 321 (by_marks (by decide) h ok320) (by_marks (by decide) h ok321)) (Book.pair 323 (by_marks (by decide) h ok322) (by_marks (by decide) h ok323))) (Book.pair 326 (Book.pair 325 (by_marks (by decide) h ok324) (by_marks (by decide) h ok325)) (Book.pair 327 (by_marks (by decide) h ok326) (by_marks (by decide) h ok327)))) (Book.pair 332 (Book.pair 330 (Book.pair 329 (by_marks (by decide) h ok328) (by_marks (by decide) h ok329)) (Book.pair 331 (by_marks (by decide) h ok330) (by_marks (by decide) h ok331))) (Book.pair 334 (Book.pair 333 (by_marks (by decide) h ok332) (by_marks (by decide) h ok333)) (Book.pair 335 (by_marks (by decide) h ok334) (by_marks (by decide) h ok335)))))
private def label336 : List Mark := [.root,.stem 1 4,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 3 false]
private def right336 : List Mark := [.root,.stem 1 4,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 0 true]
private theorem ok336 : backed 7 g336 label336 right336 = true := by decide +kernel
private def label337 : List Mark := [.root,.stem 1 4,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 false]
private def right337 : List Mark := [.root,.stem 1 4,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true]
private theorem ok337 : backed 7 g337 label337 right337 = true := by decide +kernel
private def label338 : List Mark := [.root,.stem 1 4,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 false]
private def right338 : List Mark := [.root,.stem 1 4,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true]
private theorem ok338 : backed 7 g338 label338 right338 = true := by decide +kernel
private def label339 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 3 true,.aux 1 3 false]
private def right339 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 0 true,.aux 1 0 false]
private theorem ok339 : backed 7 g339 label339 right339 = true := by decide +kernel
private def label340 : List Mark := [.root,.stem 1 0,.stem 1 3,.stem 1 1,.stem 1 2,.aux 1 3 true,.aux 1 2 false]
private def right340 : List Mark := [.root,.stem 1 0,.stem 1 3,.stem 1 1,.stem 1 2,.aux 1 0 true,.aux 1 0 false]
private theorem ok340 : backed 7 g340 label340 right340 = true := by decide +kernel
private def label341 : List Mark := [.root,.stem 1 0,.stem 1 3,.stem 1 1,.stem 1 2,.aux 1 2 true,.aux 1 3 false]
private def right341 : List Mark := [.root,.stem 1 0,.stem 1 3,.stem 1 1,.stem 1 2,.aux 1 0 true,.aux 1 0 false]
private theorem ok341 : backed 7 g341 label341 right341 = true := by decide +kernel
private def label342 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 2 false]
private def right342 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok342 : backed 7 g342 label342 right342 = true := by decide +kernel
private def label343 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true,.aux 1 0 false]
private def right343 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok343 : backed 7 g343 label343 right343 = true := by decide +kernel
private def label344 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 3 true,.aux 1 1 false]
private def right344 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok344 : backed 7 g344 label344 right344 = true := by decide +kernel
private def label345 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 1 true,.aux 1 3 false]
private def right345 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok345 : backed 7 g345 label345 right345 = true := by decide +kernel
private def label346 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 1 true,.aux 1 2 false]
private def right346 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok346 : backed 7 g346 label346 right346 = true := by decide +kernel
private def label347 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true,.aux 1 1 false]
private def right347 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok347 : backed 7 g347 label347 right347 = true := by decide +kernel
private def label348 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true,.aux 1 2 false]
private def right348 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok348 : backed 7 g348 label348 right348 = true := by decide +kernel
private def label349 : List Mark := [.root,.stem 1 1,.stem 1 3,.stem 1 0,.stem 1 2,.aux 1 0 true,.aux 1 3 false]
private def right349 : List Mark := [.root,.stem 1 1,.stem 1 3,.stem 1 0,.stem 1 2,.aux 1 0 true,.aux 1 0 false]
private theorem ok349 : backed 7 g349 label349 right349 = true := by decide +kernel
private def label350 : List Mark := [.root,.stem 1 1,.stem 1 3,.stem 1 0,.stem 1 2,.aux 1 3 true,.aux 1 0 false]
private def right350 : List Mark := [.root,.stem 1 1,.stem 1 3,.stem 1 0,.stem 1 2,.aux 1 0 true,.aux 1 0 false]
private theorem ok350 : backed 7 g350 label350 right350 = true := by decide +kernel
private def label351 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 false]
private def right351 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok351 : backed 7 g351 label351 right351 = true := by decide +kernel
theorem sym336 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part336.done (Solved 7 T B) :=
  (Book.pair 344 (Book.pair 340 (Book.pair 338 (Book.pair 337 (by_marks (by decide) h ok336) (by_marks (by decide) h ok337)) (Book.pair 339 (by_marks (by decide) h ok338) (by_marks (by decide) h ok339))) (Book.pair 342 (Book.pair 341 (by_marks (by decide) h ok340) (by_marks (by decide) h ok341)) (Book.pair 343 (by_marks (by decide) h ok342) (by_marks (by decide) h ok343)))) (Book.pair 348 (Book.pair 346 (Book.pair 345 (by_marks (by decide) h ok344) (by_marks (by decide) h ok345)) (Book.pair 347 (by_marks (by decide) h ok346) (by_marks (by decide) h ok347))) (Book.pair 350 (Book.pair 349 (by_marks (by decide) h ok348) (by_marks (by decide) h ok349)) (Book.pair 351 (by_marks (by decide) h ok350) (by_marks (by decide) h ok351)))))
private def label352 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private def right352 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok352 : backed 7 g352 label352 right352 = true := by decide +kernel
private def label353 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 false]
private def right353 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok353 : backed 7 g353 label353 right353 = true := by decide +kernel
private def label354 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 0 false]
private def right354 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok354 : backed 7 g354 label354 right354 = true := by decide +kernel
private def label355 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 3 true,.aux 1 3 true]
private def right355 : List Mark := [.root,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 0 true,.aux 1 0 false]
private theorem ok355 : backed 7 g355 label355 right355 = true := by decide +kernel
private def label356 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true,.aux 1 2 true]
private def right356 : List Mark := [.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok356 : backed 7 g356 label356 right356 = true := by decide +kernel
private def label357 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 true]
private def right357 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok357 : backed 7 g357 label357 right357 = true := by decide +kernel
private def label358 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true]
private def right358 : List Mark := [.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok358 : backed 7 g358 label358 right358 = true := by decide +kernel
private def label359 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.stem 0 1,.stem 0 0]
private def right359 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.stem 0 1,.stem 0 0]
private theorem ok359 : backed 7 g359 label359 right359 = true := by decide +kernel
private def label360 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.stem 0 0,.aux 2 3 true]
private def right360 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.stem 0 0,.aux 2 0 true]
private theorem ok360 : backed 7 g360 label360 right360 = true := by decide +kernel
private def label361 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.stem 0 0,.aux 0 0 false]
private def right361 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.stem 0 0,.aux 0 0 true]
private theorem ok361 : backed 7 g361 label361 right361 = true := by decide +kernel
private def label362 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.stem 0 0,.aux 2 2 true]
private def right362 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.stem 0 0,.aux 2 0 true]
private theorem ok362 : backed 7 g362 label362 right362 = true := by decide +kernel
private def label363 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 2 1 true]
private def right363 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 2 0 true]
private theorem ok363 : backed 7 g363 label363 right363 = true := by decide +kernel
private def label364 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true]
private def right364 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true]
private theorem ok364 : backed 7 g364 label364 right364 = true := by decide +kernel
private def label365 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 2,.stem 2 3,.aux 2 3 true,.aux 2 3 true]
private def right365 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 2,.stem 2 3,.aux 2 0 true,.aux 2 0 false]
private theorem ok365 : backed 7 g365 label365 right365 = true := by decide +kernel
private def label366 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.aux 2 3 true,.aux 2 3 true]
private def right366 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.aux 2 0 true,.aux 2 0 false]
private theorem ok366 : backed 7 g366 label366 right366 = true := by decide +kernel
private def label367 : List Mark := [.root,.stem 2 0,.stem 2 3,.stem 2 1,.stem 2 2,.aux 2 3 true,.aux 2 2 true]
private def right367 : List Mark := [.root,.stem 2 0,.stem 2 3,.stem 2 1,.stem 2 2,.aux 2 0 true,.aux 2 0 false]
private theorem ok367 : backed 7 g367 label367 right367 = true := by decide +kernel
theorem sym352 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part352.done (Solved 7 T B) :=
  (Book.pair 360 (Book.pair 356 (Book.pair 354 (Book.pair 353 (by_marks (by decide) h ok352) (by_marks (by decide) h ok353)) (Book.pair 355 (by_marks (by decide) h ok354) (by_marks (by decide) h ok355))) (Book.pair 358 (Book.pair 357 (by_marks (by decide) h ok356) (by_marks (by decide) h ok357)) (Book.pair 359 (by_marks (by decide) h ok358) (by_marks (by decide) h ok359)))) (Book.pair 364 (Book.pair 362 (Book.pair 361 (by_marks (by decide) h ok360) (by_marks (by decide) h ok361)) (Book.pair 363 (by_marks (by decide) h ok362) (by_marks (by decide) h ok363))) (Book.pair 366 (Book.pair 365 (by_marks (by decide) h ok364) (by_marks (by decide) h ok365)) (Book.pair 367 (by_marks (by decide) h ok366) (by_marks (by decide) h ok367)))))
private def label368 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.aux 2 2 true]
private def right368 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok368 : backed 7 g368 label368 right368 = true := by decide +kernel
private def label369 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 3 true,.aux 2 1 true]
private def right369 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok369 : backed 7 g369 label369 right369 = true := by decide +kernel
private def label370 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 1 true,.aux 2 2 true]
private def right370 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok370 : backed 7 g370 label370 right370 = true := by decide +kernel
private def label371 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 2 true,.aux 2 2 true]
private def right371 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok371 : backed 7 g371 label371 right371 = true := by decide +kernel
private def label372 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 1,.stem 2 2,.aux 2 2 true,.aux 2 2 true]
private def right372 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 1,.stem 2 2,.aux 2 0 true,.aux 2 0 false]
private theorem ok372 : backed 7 g372 label372 right372 = true := by decide +kernel
private def label373 : List Mark := [.root,.stem 2 1,.stem 2 3,.stem 2 0,.stem 2 2,.aux 2 0 true,.aux 2 3 true]
private def right373 : List Mark := [.root,.stem 2 1,.stem 2 3,.stem 2 0,.stem 2 2,.aux 2 0 true,.aux 2 0 false]
private theorem ok373 : backed 7 g373 label373 right373 = true := by decide +kernel
private def label374 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 1 true,.aux 2 1 true]
private def right374 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok374 : backed 7 g374 label374 right374 = true := by decide +kernel
private def label375 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true]
private def right375 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok375 : backed 7 g375 label375 right375 = true := by decide +kernel
private def label376 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 1 true]
private def right376 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok376 : backed 7 g376 label376 right376 = true := by decide +kernel
private def label377 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true]
private def right377 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok377 : backed 7 g377 label377 right377 = true := by decide +kernel
private def label378 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 1 true,.aux 2 1 true]
private def right378 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok378 : backed 7 g378 label378 right378 = true := by decide +kernel
private def label379 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.stem 0 0,.aux 0 0 true]
private def right379 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.stem 0 0,.aux 0 0 true]
private theorem ok379 : backed 7 g379 label379 right379 = true := by decide +kernel
private def label380 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.aux 2 3 true,.aux 2 3 true]
private def right380 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 3,.stem 2 2,.aux 2 0 true,.aux 2 0 false]
private theorem ok380 : backed 7 g380 label380 right380 = true := by decide +kernel
private def label381 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 2 true,.aux 2 2 true]
private def right381 : List Mark := [.root,.stem 2 3,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok381 : backed 7 g381 label381 right381 = true := by decide +kernel
private def label382 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 1 true,.aux 2 1 true]
private def right382 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok382 : backed 7 g382 label382 right382 = true := by decide +kernel
private def label383 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true]
private def right383 : List Mark := [.root,.stem 2 3,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok383 : backed 7 g383 label383 right383 = true := by decide +kernel
theorem sym368 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part368.done (Solved 7 T B) :=
  (Book.pair 376 (Book.pair 372 (Book.pair 370 (Book.pair 369 (by_marks (by decide) h ok368) (by_marks (by decide) h ok369)) (Book.pair 371 (by_marks (by decide) h ok370) (by_marks (by decide) h ok371))) (Book.pair 374 (Book.pair 373 (by_marks (by decide) h ok372) (by_marks (by decide) h ok373)) (Book.pair 375 (by_marks (by decide) h ok374) (by_marks (by decide) h ok375)))) (Book.pair 380 (Book.pair 378 (Book.pair 377 (by_marks (by decide) h ok376) (by_marks (by decide) h ok377)) (Book.pair 379 (by_marks (by decide) h ok378) (by_marks (by decide) h ok379))) (Book.pair 382 (Book.pair 381 (by_marks (by decide) h ok380) (by_marks (by decide) h ok381)) (Book.pair 383 (by_marks (by decide) h ok382) (by_marks (by decide) h ok383)))))

end MelissenBridge.Graphs.C7
