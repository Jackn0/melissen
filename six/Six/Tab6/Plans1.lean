import Six.Tab6.Book
import Six.Symbolic

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C6
open Malfatti Coding Coding.Tab6

open MelissenBridge.Model
private theorem one1 (T : Triangle) {g : Graph} {p : Plan} (h : planOK 6 g p = true) :
    (Book.single g).done (Solved 6 T (goal T 6)) := planned T (by decide) h
def planS288 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 true,.stem 0 0]⟩
private theorem ok288 : planOK 6 g288 planS288 = true := by decide +kernel
def planS289 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0]⟩
private theorem ok289 : planOK 6 g289 planS289 = true := by decide +kernel
def planS290 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true,.stem 0 0]⟩
private theorem ok290 : planOK 6 g290 planS290 = true := by decide +kernel
def planS291 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.stem 0 0]⟩
private theorem ok291 : planOK 6 g291 planS291 = true := by decide +kernel
def planS292 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.stem 0 0]⟩
private theorem ok292 : planOK 6 g292 planS292 = true := by decide +kernel
def planS293 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.stem 0 0]⟩
private theorem ok293 : planOK 6 g293 planS293 = true := by decide +kernel
def planS294 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.stem 0 0]⟩
private theorem ok294 : planOK 6 g294 planS294 = true := by decide +kernel
def planS295 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.stem 0 0]⟩
private theorem ok295 : planOK 6 g295 planS295 = true := by decide +kernel
def planS296 : Plan := ⟨0,4,0,[.root,.stem 1 0,.stem 1 1,.stem 1 3,.stem 1 2,.aux 1 3 false]⟩
private theorem ok296 : planOK 6 g296 planS296 = true := by decide +kernel
def planS297 : Plan := ⟨0,4,0,[.root,.stem 1 3,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 false]⟩
private theorem ok297 : planOK 6 g297 planS297 = true := by decide +kernel
def planS298 : Plan := ⟨0,4,0,[.root,.stem 1 3,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 false]⟩
private theorem ok298 : planOK 6 g298 planS298 = true := by decide +kernel
def planS299 : Plan := ⟨0,4,0,[.root,.stem 1 3,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 false]⟩
private theorem ok299 : planOK 6 g299 planS299 = true := by decide +kernel
def planS300 : Plan := ⟨0,3,0,[.root,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true,.aux 1 2 false]⟩
private theorem ok300 : planOK 6 g300 planS300 = true := by decide +kernel
def planS301 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 2 false]⟩
private theorem ok301 : planOK 6 g301 planS301 = true := by decide +kernel
def planS302 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 2 true,.aux 1 0 false]⟩
private theorem ok302 : planOK 6 g302 planS302 = true := by decide +kernel
def planS303 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 2 true,.aux 1 1 false]⟩
private theorem ok303 : planOK 6 g303 planS303 = true := by decide +kernel
theorem sym288 (T : Triangle) : part288.done (Solved 6 T (goal T 6)) :=
  (Book.pair 296 (Book.pair 292 (Book.pair 290 (Book.pair 289 (one1 T ok288) (one1 T ok289)) (Book.pair 291 (one1 T ok290) (one1 T ok291))) (Book.pair 294 (Book.pair 293 (one1 T ok292) (one1 T ok293)) (Book.pair 295 (one1 T ok294) (one1 T ok295)))) (Book.pair 300 (Book.pair 298 (Book.pair 297 (one1 T ok296) (one1 T ok297)) (Book.pair 299 (one1 T ok298) (one1 T ok299))) (Book.pair 302 (Book.pair 301 (one1 T ok300) (one1 T ok301)) (Book.pair 303 (one1 T ok302) (one1 T ok303)))))
def planS304 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 2 false]⟩
private theorem ok304 : planOK 6 g304 planS304 = true := by decide +kernel
def planS305 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 false]⟩
private theorem ok305 : planOK 6 g305 planS305 = true := by decide +kernel
def planS306 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]⟩
private theorem ok306 : planOK 6 g306 planS306 = true := by decide +kernel
def planS307 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 false]⟩
private theorem ok307 : planOK 6 g307 planS307 = true := by decide +kernel
def planS308 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 0 false]⟩
private theorem ok308 : planOK 6 g308 planS308 = true := by decide +kernel
def planS309 : Plan := ⟨0,3,0,[.root,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 true,.aux 1 2 true]⟩
private theorem ok309 : planOK 6 g309 planS309 = true := by decide +kernel
def planS310 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 true]⟩
private theorem ok310 : planOK 6 g310 planS310 = true := by decide +kernel
def planS311 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok311 : planOK 6 g311 planS311 = true := by decide +kernel
def planS312 : Plan := ⟨0,2,0,[.root,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 true,.aux 1 1 false]⟩
private theorem ok312 : planOK 6 g312 planS312 = true := by decide +kernel
def planS313 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 false]⟩
private theorem ok313 : planOK 6 g313 planS313 = true := by decide +kernel
def planS314 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 1 false]⟩
private theorem ok314 : planOK 6 g314 planS314 = true := by decide +kernel
def planS315 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 true,.aux 1 0 false]⟩
private theorem ok315 : planOK 6 g315 planS315 = true := by decide +kernel
def planS316 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 true,.aux 1 1 false]⟩
private theorem ok316 : planOK 6 g316 planS316 = true := by decide +kernel
def planS317 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 false]⟩
private theorem ok317 : planOK 6 g317 planS317 = true := by decide +kernel
def planS318 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 1 false]⟩
private theorem ok318 : planOK 6 g318 planS318 = true := by decide +kernel
def planS319 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true,.aux 1 0 false]⟩
private theorem ok319 : planOK 6 g319 planS319 = true := by decide +kernel
theorem sym304 (T : Triangle) : part304.done (Solved 6 T (goal T 6)) :=
  (Book.pair 312 (Book.pair 308 (Book.pair 306 (Book.pair 305 (one1 T ok304) (one1 T ok305)) (Book.pair 307 (one1 T ok306) (one1 T ok307))) (Book.pair 310 (Book.pair 309 (one1 T ok308) (one1 T ok309)) (Book.pair 311 (one1 T ok310) (one1 T ok311)))) (Book.pair 316 (Book.pair 314 (Book.pair 313 (one1 T ok312) (one1 T ok313)) (Book.pair 315 (one1 T ok314) (one1 T ok315))) (Book.pair 318 (Book.pair 317 (one1 T ok316) (one1 T ok317)) (Book.pair 319 (one1 T ok318) (one1 T ok319)))))
def planS320 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true,.aux 1 0 false]⟩
private theorem ok320 : planOK 6 g320 planS320 = true := by decide +kernel
def planS321 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true,.aux 1 1 false]⟩
private theorem ok321 : planOK 6 g321 planS321 = true := by decide +kernel
def planS322 : Plan := ⟨0,2,0,[.root,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 true,.aux 1 1 true]⟩
private theorem ok322 : planOK 6 g322 planS322 = true := by decide +kernel
def planS323 : Plan := ⟨0,2,0,[.root,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 true,.aux 1 1 true]⟩
private theorem ok323 : planOK 6 g323 planS323 = true := by decide +kernel
def planS324 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok324 : planOK 6 g324 planS324 = true := by decide +kernel
def planS325 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok325 : planOK 6 g325 planS325 = true := by decide +kernel
def planS326 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok326 : planOK 6 g326 planS326 = true := by decide +kernel
def planS327 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 1 true,.aux 1 1 true]⟩
private theorem ok327 : planOK 6 g327 planS327 = true := by decide +kernel
def planS328 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok328 : planOK 6 g328 planS328 = true := by decide +kernel
def planS329 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok329 : planOK 6 g329 planS329 = true := by decide +kernel
def planS330 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok330 : planOK 6 g330 planS330 = true := by decide +kernel
def planS331 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true,.aux 1 1 true]⟩
private theorem ok331 : planOK 6 g331 planS331 = true := by decide +kernel
def planS332 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true,.aux 1 1 true]⟩
private theorem ok332 : planOK 6 g332 planS332 = true := by decide +kernel
def planS333 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 1 1 true,.aux 1 1 true]⟩
private theorem ok333 : planOK 6 g333 planS333 = true := by decide +kernel
def planS334 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 false]⟩
private theorem ok334 : planOK 6 g334 planS334 = true := by decide +kernel
def planS335 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 false]⟩
private theorem ok335 : planOK 6 g335 planS335 = true := by decide +kernel
theorem sym320 (T : Triangle) : part320.done (Solved 6 T (goal T 6)) :=
  (Book.pair 328 (Book.pair 324 (Book.pair 322 (Book.pair 321 (one1 T ok320) (one1 T ok321)) (Book.pair 323 (one1 T ok322) (one1 T ok323))) (Book.pair 326 (Book.pair 325 (one1 T ok324) (one1 T ok325)) (Book.pair 327 (one1 T ok326) (one1 T ok327)))) (Book.pair 332 (Book.pair 330 (Book.pair 329 (one1 T ok328) (one1 T ok329)) (Book.pair 331 (one1 T ok330) (one1 T ok331))) (Book.pair 334 (Book.pair 333 (one1 T ok332) (one1 T ok333)) (Book.pair 335 (one1 T ok334) (one1 T ok335)))))
def planS336 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 false]⟩
private theorem ok336 : planOK 6 g336 planS336 = true := by decide +kernel
def planS337 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 false]⟩
private theorem ok337 : planOK 6 g337 planS337 = true := by decide +kernel
def planS338 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 false]⟩
private theorem ok338 : planOK 6 g338 planS338 = true := by decide +kernel
def planS339 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok339 : planOK 6 g339 planS339 = true := by decide +kernel
def planS340 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok340 : planOK 6 g340 planS340 = true := by decide +kernel
def planS341 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok341 : planOK 6 g341 planS341 = true := by decide +kernel
def planS342 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok342 : planOK 6 g342 planS342 = true := by decide +kernel
def planS343 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok343 : planOK 6 g343 planS343 = true := by decide +kernel
def planS344 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok344 : planOK 6 g344 planS344 = true := by decide +kernel
def planS345 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok345 : planOK 6 g345 planS345 = true := by decide +kernel
def planS346 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok346 : planOK 6 g346 planS346 = true := by decide +kernel
def planS347 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok347 : planOK 6 g347 planS347 = true := by decide +kernel
def planS348 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok348 : planOK 6 g348 planS348 = true := by decide +kernel
def planS349 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok349 : planOK 6 g349 planS349 = true := by decide +kernel
def planS350 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok350 : planOK 6 g350 planS350 = true := by decide +kernel
def planS351 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok351 : planOK 6 g351 planS351 = true := by decide +kernel
theorem sym336 (T : Triangle) : part336.done (Solved 6 T (goal T 6)) :=
  (Book.pair 344 (Book.pair 340 (Book.pair 338 (Book.pair 337 (one1 T ok336) (one1 T ok337)) (Book.pair 339 (one1 T ok338) (one1 T ok339))) (Book.pair 342 (Book.pair 341 (one1 T ok340) (one1 T ok341)) (Book.pair 343 (one1 T ok342) (one1 T ok343)))) (Book.pair 348 (Book.pair 346 (Book.pair 345 (one1 T ok344) (one1 T ok345)) (Book.pair 347 (one1 T ok346) (one1 T ok347))) (Book.pair 350 (Book.pair 349 (one1 T ok348) (one1 T ok349)) (Book.pair 351 (one1 T ok350) (one1 T ok351)))))
def planS352 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok352 : planOK 6 g352 planS352 = true := by decide +kernel
def planS353 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok353 : planOK 6 g353 planS353 = true := by decide +kernel
def planS354 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok354 : planOK 6 g354 planS354 = true := by decide +kernel
def planS355 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok355 : planOK 6 g355 planS355 = true := by decide +kernel
def planS356 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok356 : planOK 6 g356 planS356 = true := by decide +kernel
def planS357 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok357 : planOK 6 g357 planS357 = true := by decide +kernel
def planS358 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok358 : planOK 6 g358 planS358 = true := by decide +kernel
def planS359 : Plan := ⟨0,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok359 : planOK 6 g359 planS359 = true := by decide +kernel
def planS360 : Plan := ⟨2,0,3,[.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 1,.stem 0 0]⟩
private theorem ok360 : planOK 6 g360 planS360 = true := by decide +kernel
def planS361 : Plan := ⟨1,0,3,[.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 0 0,.aux 2 2 true]⟩
private theorem ok361 : planOK 6 g361 planS361 = true := by decide +kernel
def planS362 : Plan := ⟨1,0,3,[.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 0 0 false]⟩
private theorem ok362 : planOK 6 g362 planS362 = true := by decide +kernel
def planS363 : Plan := ⟨1,0,3,[.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 2 1 true]⟩
private theorem ok363 : planOK 6 g363 planS363 = true := by decide +kernel
def planS364 : Plan := ⟨1,0,3,[.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 0 0,.aux 2 0 true]⟩
private theorem ok364 : planOK 6 g364 planS364 = true := by decide +kernel
def planS365 : Plan := ⟨0,0,3,[.root,.stem 2 0,.stem 2 1,.stem 2 2,.aux 2 2 true,.aux 2 2 true]⟩
private theorem ok365 : planOK 6 g365 planS365 = true := by decide +kernel
def planS366 : Plan := ⟨0,0,3,[.root,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 2 true,.aux 2 2 true]⟩
private theorem ok366 : planOK 6 g366 planS366 = true := by decide +kernel
def planS367 : Plan := ⟨0,0,3,[.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true,.aux 2 2 true]⟩
private theorem ok367 : planOK 6 g367 planS367 = true := by decide +kernel
theorem sym352 (T : Triangle) : part352.done (Solved 6 T (goal T 6)) :=
  (Book.pair 360 (Book.pair 356 (Book.pair 354 (Book.pair 353 (one1 T ok352) (one1 T ok353)) (Book.pair 355 (one1 T ok354) (one1 T ok355))) (Book.pair 358 (Book.pair 357 (one1 T ok356) (one1 T ok357)) (Book.pair 359 (one1 T ok358) (one1 T ok359)))) (Book.pair 364 (Book.pair 362 (Book.pair 361 (one1 T ok360) (one1 T ok361)) (Book.pair 363 (one1 T ok362) (one1 T ok363))) (Book.pair 366 (Book.pair 365 (one1 T ok364) (one1 T ok365)) (Book.pair 367 (one1 T ok366) (one1 T ok367)))))
def planS368 : Plan := ⟨0,0,3,[.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 2 true,.aux 2 1 true]⟩
private theorem ok368 : planOK 6 g368 planS368 = true := by decide +kernel
def planS369 : Plan := ⟨0,0,3,[.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok369 : planOK 6 g369 planS369 = true := by decide +kernel
def planS370 : Plan := ⟨0,0,3,[.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok370 : planOK 6 g370 planS370 = true := by decide +kernel
def planS371 : Plan := ⟨0,0,3,[.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 1 true]⟩
private theorem ok371 : planOK 6 g371 planS371 = true := by decide +kernel
def planS372 : Plan := ⟨0,0,3,[.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok372 : planOK 6 g372 planS372 = true := by decide +kernel
def planS373 : Plan := ⟨0,0,3,[.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok373 : planOK 6 g373 planS373 = true := by decide +kernel
def planS374 : Plan := ⟨1,0,3,[.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 0 0,.aux 0 0 true]⟩
private theorem ok374 : planOK 6 g374 planS374 = true := by decide +kernel
def planS375 : Plan := ⟨0,0,3,[.root,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 2 true,.aux 2 2 true]⟩
private theorem ok375 : planOK 6 g375 planS375 = true := by decide +kernel
def planS376 : Plan := ⟨0,0,3,[.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok376 : planOK 6 g376 planS376 = true := by decide +kernel
def planS377 : Plan := ⟨0,0,3,[.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok377 : planOK 6 g377 planS377 = true := by decide +kernel
def planS378 : Plan := ⟨2,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 1,.stem 0 0]⟩
private theorem ok378 : planOK 6 g378 planS378 = true := by decide +kernel
def planS379 : Plan := ⟨1,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true]⟩
private theorem ok379 : planOK 6 g379 planS379 = true := by decide +kernel
def planS380 : Plan := ⟨1,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 false]⟩
private theorem ok380 : planOK 6 g380 planS380 = true := by decide +kernel
def planS381 : Plan := ⟨1,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 1 true]⟩
private theorem ok381 : planOK 6 g381 planS381 = true := by decide +kernel
def planS382 : Plan := ⟨0,1,2,[.root,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok382 : planOK 6 g382 planS382 = true := by decide +kernel
def planS383 : Plan := ⟨0,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok383 : planOK 6 g383 planS383 = true := by decide +kernel
theorem sym368 (T : Triangle) : part368.done (Solved 6 T (goal T 6)) :=
  (Book.pair 376 (Book.pair 372 (Book.pair 370 (Book.pair 369 (one1 T ok368) (one1 T ok369)) (Book.pair 371 (one1 T ok370) (one1 T ok371))) (Book.pair 374 (Book.pair 373 (one1 T ok372) (one1 T ok373)) (Book.pair 375 (one1 T ok374) (one1 T ok375)))) (Book.pair 380 (Book.pair 378 (Book.pair 377 (one1 T ok376) (one1 T ok377)) (Book.pair 379 (one1 T ok378) (one1 T ok379))) (Book.pair 382 (Book.pair 381 (one1 T ok380) (one1 T ok381)) (Book.pair 383 (one1 T ok382) (one1 T ok383)))))
def planS384 : Plan := ⟨0,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 1 true]⟩
private theorem ok384 : planOK 6 g384 planS384 = true := by decide +kernel
def planS385 : Plan := ⟨0,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok385 : planOK 6 g385 planS385 = true := by decide +kernel
def planS386 : Plan := ⟨0,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok386 : planOK 6 g386 planS386 = true := by decide +kernel
def planS387 : Plan := ⟨2,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0]⟩
private theorem ok387 : planOK 6 g387 planS387 = true := by decide +kernel
def planS388 : Plan := ⟨2,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 1,.stem 0 0]⟩
private theorem ok388 : planOK 6 g388 planS388 = true := by decide +kernel
def planS389 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 2 0 true]⟩
private theorem ok389 : planOK 6 g389 planS389 = true := by decide +kernel
def planS390 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false]⟩
private theorem ok390 : planOK 6 g390 planS390 = true := by decide +kernel
def planS391 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 2 1 true]⟩
private theorem ok391 : planOK 6 g391 planS391 = true := by decide +kernel
def planS392 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 0,.aux 2 0 true]⟩
private theorem ok392 : planOK 6 g392 planS392 = true := by decide +kernel
def planS393 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 0,.aux 0 0 false]⟩
private theorem ok393 : planOK 6 g393 planS393 = true := by decide +kernel
def planS394 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 0,.aux 2 1 true]⟩
private theorem ok394 : planOK 6 g394 planS394 = true := by decide +kernel
def planS395 : Plan := ⟨0,0,2,[.root,.stem 2 0,.stem 2 1,.aux 2 1 false,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok395 : planOK 6 g395 planS395 = true := by decide +kernel
def planS396 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok396 : planOK 6 g396 planS396 = true := by decide +kernel
def planS397 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 1 true]⟩
private theorem ok397 : planOK 6 g397 planS397 = true := by decide +kernel
def planS398 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok398 : planOK 6 g398 planS398 = true := by decide +kernel
def planS399 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok399 : planOK 6 g399 planS399 = true := by decide +kernel
theorem sym384 (T : Triangle) : part384.done (Solved 6 T (goal T 6)) :=
  (Book.pair 392 (Book.pair 388 (Book.pair 386 (Book.pair 385 (one1 T ok384) (one1 T ok385)) (Book.pair 387 (one1 T ok386) (one1 T ok387))) (Book.pair 390 (Book.pair 389 (one1 T ok388) (one1 T ok389)) (Book.pair 391 (one1 T ok390) (one1 T ok391)))) (Book.pair 396 (Book.pair 394 (Book.pair 393 (one1 T ok392) (one1 T ok393)) (Book.pair 395 (one1 T ok394) (one1 T ok395))) (Book.pair 398 (Book.pair 397 (one1 T ok396) (one1 T ok397)) (Book.pair 399 (one1 T ok398) (one1 T ok399)))))
def planS400 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok400 : planOK 6 g400 planS400 = true := by decide +kernel
def planS401 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok401 : planOK 6 g401 planS401 = true := by decide +kernel
def planS402 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.aux 2 0 true,.aux 2 1 true]⟩
private theorem ok402 : planOK 6 g402 planS402 = true := by decide +kernel
def planS403 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok403 : planOK 6 g403 planS403 = true := by decide +kernel
def planS404 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok404 : planOK 6 g404 planS404 = true := by decide +kernel
def planS405 : Plan := ⟨1,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 1 0 false]⟩
private theorem ok405 : planOK 6 g405 planS405 = true := by decide +kernel
def planS406 : Plan := ⟨1,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 0 0 true]⟩
private theorem ok406 : planOK 6 g406 planS406 = true := by decide +kernel
def planS407 : Plan := ⟨0,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 false]⟩
private theorem ok407 : planOK 6 g407 planS407 = true := by decide +kernel
def planS408 : Plan := ⟨0,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 true,.aux 1 0 false]⟩
private theorem ok408 : planOK 6 g408 planS408 = true := by decide +kernel
def planS409 : Plan := ⟨0,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok409 : planOK 6 g409 planS409 = true := by decide +kernel
def planS410 : Plan := ⟨0,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok410 : planOK 6 g410 planS410 = true := by decide +kernel
def planS411 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 true]⟩
private theorem ok411 : planOK 6 g411 planS411 = true := by decide +kernel
def planS412 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 0,.aux 0 0 true]⟩
private theorem ok412 : planOK 6 g412 planS412 = true := by decide +kernel
def planS413 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 2 0 false]⟩
private theorem ok413 : planOK 6 g413 planS413 = true := by decide +kernel
def planS414 : Plan := ⟨1,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 0,.aux 2 1 false]⟩
private theorem ok414 : planOK 6 g414 planS414 = true := by decide +kernel
def planS415 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 false]⟩
private theorem ok415 : planOK 6 g415 planS415 = true := by decide +kernel
theorem sym400 (T : Triangle) : part400.done (Solved 6 T (goal T 6)) :=
  (Book.pair 408 (Book.pair 404 (Book.pair 402 (Book.pair 401 (one1 T ok400) (one1 T ok401)) (Book.pair 403 (one1 T ok402) (one1 T ok403))) (Book.pair 406 (Book.pair 405 (one1 T ok404) (one1 T ok405)) (Book.pair 407 (one1 T ok406) (one1 T ok407)))) (Book.pair 412 (Book.pair 410 (Book.pair 409 (one1 T ok408) (one1 T ok409)) (Book.pair 411 (one1 T ok410) (one1 T ok411))) (Book.pair 414 (Book.pair 413 (one1 T ok412) (one1 T ok413)) (Book.pair 415 (one1 T ok414) (one1 T ok415)))))
def planS416 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok416 : planOK 6 g416 planS416 = true := by decide +kernel
def planS417 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 1 true,.aux 2 0 false]⟩
private theorem ok417 : planOK 6 g417 planS417 = true := by decide +kernel
def planS418 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok418 : planOK 6 g418 planS418 = true := by decide +kernel
def planS419 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok419 : planOK 6 g419 planS419 = true := by decide +kernel
def planS420 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.aux 2 0 true,.aux 2 1 false]⟩
private theorem ok420 : planOK 6 g420 planS420 = true := by decide +kernel
def planS421 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.aux 2 1 true,.aux 2 1 false]⟩
private theorem ok421 : planOK 6 g421 planS421 = true := by decide +kernel
def planS422 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.aux 2 1 true,.aux 2 1 true]⟩
private theorem ok422 : planOK 6 g422 planS422 = true := by decide +kernel
def planS423 : Plan := ⟨0,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok423 : planOK 6 g423 planS423 = true := by decide +kernel
def planS424 : Plan := ⟨0,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok424 : planOK 6 g424 planS424 = true := by decide +kernel
def planS425 : Plan := ⟨0,1,2,[.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok425 : planOK 6 g425 planS425 = true := by decide +kernel
def planS426 : Plan := ⟨0,0,2,[.root,.stem 2 0,.stem 2 1,.aux 2 1 false,.aux 2 1 false,.aux 2 1 false]⟩
private theorem ok426 : planOK 6 g426 planS426 = true := by decide +kernel
def planS427 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok427 : planOK 6 g427 planS427 = true := by decide +kernel
def planS428 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok428 : planOK 6 g428 planS428 = true := by decide +kernel
def planS429 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok429 : planOK 6 g429 planS429 = true := by decide +kernel
def planS430 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.aux 2 1 false,.aux 2 1 false]⟩
private theorem ok430 : planOK 6 g430 planS430 = true := by decide +kernel
def planS431 : Plan := ⟨0,0,2,[.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.aux 2 1 false,.aux 2 1 false]⟩
private theorem ok431 : planOK 6 g431 planS431 = true := by decide +kernel
theorem sym416 (T : Triangle) : part416.done (Solved 6 T (goal T 6)) :=
  (Book.pair 424 (Book.pair 420 (Book.pair 418 (Book.pair 417 (one1 T ok416) (one1 T ok417)) (Book.pair 419 (one1 T ok418) (one1 T ok419))) (Book.pair 422 (Book.pair 421 (one1 T ok420) (one1 T ok421)) (Book.pair 423 (one1 T ok422) (one1 T ok423)))) (Book.pair 428 (Book.pair 426 (Book.pair 425 (one1 T ok424) (one1 T ok425)) (Book.pair 427 (one1 T ok426) (one1 T ok427))) (Book.pair 430 (Book.pair 429 (one1 T ok428) (one1 T ok429)) (Book.pair 431 (one1 T ok430) (one1 T ok431)))))
def planS432 : Plan := ⟨2,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0]⟩
private theorem ok432 : planOK 6 g432 planS432 = true := by decide +kernel
def planS433 : Plan := ⟨1,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 2 0 true]⟩
private theorem ok433 : planOK 6 g433 planS433 = true := by decide +kernel
def planS434 : Plan := ⟨1,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false]⟩
private theorem ok434 : planOK 6 g434 planS434 = true := by decide +kernel
def planS435 : Plan := ⟨0,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok435 : planOK 6 g435 planS435 = true := by decide +kernel
def planS436 : Plan := ⟨0,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok436 : planOK 6 g436 planS436 = true := by decide +kernel
def planS437 : Plan := ⟨2,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 1,.stem 0 0]⟩
private theorem ok437 : planOK 6 g437 planS437 = true := by decide +kernel
def planS438 : Plan := ⟨2,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0]⟩
private theorem ok438 : planOK 6 g438 planS438 = true := by decide +kernel
def planS439 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 2 0 true]⟩
private theorem ok439 : planOK 6 g439 planS439 = true := by decide +kernel
def planS440 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false]⟩
private theorem ok440 : planOK 6 g440 planS440 = true := by decide +kernel
def planS441 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true]⟩
private theorem ok441 : planOK 6 g441 planS441 = true := by decide +kernel
def planS442 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false]⟩
private theorem ok442 : planOK 6 g442 planS442 = true := by decide +kernel
def planS443 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok443 : planOK 6 g443 planS443 = true := by decide +kernel
def planS444 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok444 : planOK 6 g444 planS444 = true := by decide +kernel
def planS445 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok445 : planOK 6 g445 planS445 = true := by decide +kernel
def planS446 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok446 : planOK 6 g446 planS446 = true := by decide +kernel
def planS447 : Plan := ⟨2,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 1,.stem 0 0]⟩
private theorem ok447 : planOK 6 g447 planS447 = true := by decide +kernel
theorem sym432 (T : Triangle) : part432.done (Solved 6 T (goal T 6)) :=
  (Book.pair 440 (Book.pair 436 (Book.pair 434 (Book.pair 433 (one1 T ok432) (one1 T ok433)) (Book.pair 435 (one1 T ok434) (one1 T ok435))) (Book.pair 438 (Book.pair 437 (one1 T ok436) (one1 T ok437)) (Book.pair 439 (one1 T ok438) (one1 T ok439)))) (Book.pair 444 (Book.pair 442 (Book.pair 441 (one1 T ok440) (one1 T ok441)) (Book.pair 443 (one1 T ok442) (one1 T ok443))) (Book.pair 446 (Book.pair 445 (one1 T ok444) (one1 T ok445)) (Book.pair 447 (one1 T ok446) (one1 T ok447)))))
def planS448 : Plan := ⟨2,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 1,.stem 0 0]⟩
private theorem ok448 : planOK 6 g448 planS448 = true := by decide +kernel
def planS449 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 2 0 true]⟩
private theorem ok449 : planOK 6 g449 planS449 = true := by decide +kernel
def planS450 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 0 0 false]⟩
private theorem ok450 : planOK 6 g450 planS450 = true := by decide +kernel
def planS451 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 2 0 true]⟩
private theorem ok451 : planOK 6 g451 planS451 = true := by decide +kernel
def planS452 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 0 0 false]⟩
private theorem ok452 : planOK 6 g452 planS452 = true := by decide +kernel
def planS453 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok453 : planOK 6 g453 planS453 = true := by decide +kernel
def planS454 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok454 : planOK 6 g454 planS454 = true := by decide +kernel
def planS455 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok455 : planOK 6 g455 planS455 = true := by decide +kernel
def planS456 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok456 : planOK 6 g456 planS456 = true := by decide +kernel
def planS457 : Plan := ⟨1,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false]⟩
private theorem ok457 : planOK 6 g457 planS457 = true := by decide +kernel
def planS458 : Plan := ⟨1,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true]⟩
private theorem ok458 : planOK 6 g458 planS458 = true := by decide +kernel
def planS459 : Plan := ⟨1,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 1 false]⟩
private theorem ok459 : planOK 6 g459 planS459 = true := by decide +kernel
def planS460 : Plan := ⟨0,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 false]⟩
private theorem ok460 : planOK 6 g460 planS460 = true := by decide +kernel
def planS461 : Plan := ⟨0,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 1 false]⟩
private theorem ok461 : planOK 6 g461 planS461 = true := by decide +kernel
def planS462 : Plan := ⟨0,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok462 : planOK 6 g462 planS462 = true := by decide +kernel
def planS463 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 1 0 false]⟩
private theorem ok463 : planOK 6 g463 planS463 = true := by decide +kernel
theorem sym448 (T : Triangle) : part448.done (Solved 6 T (goal T 6)) :=
  (Book.pair 456 (Book.pair 452 (Book.pair 450 (Book.pair 449 (one1 T ok448) (one1 T ok449)) (Book.pair 451 (one1 T ok450) (one1 T ok451))) (Book.pair 454 (Book.pair 453 (one1 T ok452) (one1 T ok453)) (Book.pair 455 (one1 T ok454) (one1 T ok455)))) (Book.pair 460 (Book.pair 458 (Book.pair 457 (one1 T ok456) (one1 T ok457)) (Book.pair 459 (one1 T ok458) (one1 T ok459))) (Book.pair 462 (Book.pair 461 (one1 T ok460) (one1 T ok461)) (Book.pair 463 (one1 T ok462) (one1 T ok463)))))
def planS464 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 0 0 true]⟩
private theorem ok464 : planOK 6 g464 planS464 = true := by decide +kernel
def planS465 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false]⟩
private theorem ok465 : planOK 6 g465 planS465 = true := by decide +kernel
def planS466 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true]⟩
private theorem ok466 : planOK 6 g466 planS466 = true := by decide +kernel
def planS467 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 2 0 false]⟩
private theorem ok467 : planOK 6 g467 planS467 = true := by decide +kernel
def planS468 : Plan := ⟨1,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 true]⟩
private theorem ok468 : planOK 6 g468 planS468 = true := by decide +kernel
def planS469 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 true,.aux 1 0 false]⟩
private theorem ok469 : planOK 6 g469 planS469 = true := by decide +kernel
def planS470 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 1 0 false]⟩
private theorem ok470 : planOK 6 g470 planS470 = true := by decide +kernel
def planS471 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 false]⟩
private theorem ok471 : planOK 6 g471 planS471 = true := by decide +kernel
def planS472 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok472 : planOK 6 g472 planS472 = true := by decide +kernel
def planS473 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok473 : planOK 6 g473 planS473 = true := by decide +kernel
def planS474 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 1 0 true]⟩
private theorem ok474 : planOK 6 g474 planS474 = true := by decide +kernel
def planS475 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 0 0 true]⟩
private theorem ok475 : planOK 6 g475 planS475 = true := by decide +kernel
def planS476 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 0 0 true]⟩
private theorem ok476 : planOK 6 g476 planS476 = true := by decide +kernel
def planS477 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 2 0 false]⟩
private theorem ok477 : planOK 6 g477 planS477 = true := by decide +kernel
def planS478 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 2 0 false]⟩
private theorem ok478 : planOK 6 g478 planS478 = true := by decide +kernel
def planS479 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 2 0 false]⟩
private theorem ok479 : planOK 6 g479 planS479 = true := by decide +kernel
theorem sym464 (T : Triangle) : part464.done (Solved 6 T (goal T 6)) :=
  (Book.pair 472 (Book.pair 468 (Book.pair 466 (Book.pair 465 (one1 T ok464) (one1 T ok465)) (Book.pair 467 (one1 T ok466) (one1 T ok467))) (Book.pair 470 (Book.pair 469 (one1 T ok468) (one1 T ok469)) (Book.pair 471 (one1 T ok470) (one1 T ok471)))) (Book.pair 476 (Book.pair 474 (Book.pair 473 (one1 T ok472) (one1 T ok473)) (Book.pair 475 (one1 T ok474) (one1 T ok475))) (Book.pair 478 (Book.pair 477 (one1 T ok476) (one1 T ok477)) (Book.pair 479 (one1 T ok478) (one1 T ok479)))))
def planS480 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 2 0 false]⟩
private theorem ok480 : planOK 6 g480 planS480 = true := by decide +kernel
def planS481 : Plan := ⟨1,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 2 0 false]⟩
private theorem ok481 : planOK 6 g481 planS481 = true := by decide +kernel
def planS482 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 true,.aux 2 0 false]⟩
private theorem ok482 : planOK 6 g482 planS482 = true := by decide +kernel
def planS483 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok483 : planOK 6 g483 planS483 = true := by decide +kernel
def planS484 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 true,.aux 2 0 false]⟩
private theorem ok484 : planOK 6 g484 planS484 = true := by decide +kernel
def planS485 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 true,.aux 2 0 false]⟩
private theorem ok485 : planOK 6 g485 planS485 = true := by decide +kernel
def planS486 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 true,.aux 2 0 false]⟩
private theorem ok486 : planOK 6 g486 planS486 = true := by decide +kernel
def planS487 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 true,.aux 2 0 true]⟩
private theorem ok487 : planOK 6 g487 planS487 = true := by decide +kernel
def planS488 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 true,.aux 2 0 false]⟩
private theorem ok488 : planOK 6 g488 planS488 = true := by decide +kernel
def planS489 : Plan := ⟨0,2,1,[.root,.stem 2 0,.stem 1 0,.stem 1 1,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok489 : planOK 6 g489 planS489 = true := by decide +kernel
def planS490 : Plan := ⟨0,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok490 : planOK 6 g490 planS490 = true := by decide +kernel
def planS491 : Plan := ⟨0,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 1 false]⟩
private theorem ok491 : planOK 6 g491 planS491 = true := by decide +kernel
def planS492 : Plan := ⟨0,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok492 : planOK 6 g492 planS492 = true := by decide +kernel
def planS493 : Plan := ⟨0,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok493 : planOK 6 g493 planS493 = true := by decide +kernel
def planS494 : Plan := ⟨0,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok494 : planOK 6 g494 planS494 = true := by decide +kernel
def planS495 : Plan := ⟨0,2,1,[.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok495 : planOK 6 g495 planS495 = true := by decide +kernel
theorem sym480 (T : Triangle) : part480.done (Solved 6 T (goal T 6)) :=
  (Book.pair 488 (Book.pair 484 (Book.pair 482 (Book.pair 481 (one1 T ok480) (one1 T ok481)) (Book.pair 483 (one1 T ok482) (one1 T ok483))) (Book.pair 486 (Book.pair 485 (one1 T ok484) (one1 T ok485)) (Book.pair 487 (one1 T ok486) (one1 T ok487)))) (Book.pair 492 (Book.pair 490 (Book.pair 489 (one1 T ok488) (one1 T ok489)) (Book.pair 491 (one1 T ok490) (one1 T ok491))) (Book.pair 494 (Book.pair 493 (one1 T ok492) (one1 T ok493)) (Book.pair 495 (one1 T ok494) (one1 T ok495)))))
def planS496 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok496 : planOK 6 g496 planS496 = true := by decide +kernel
def planS497 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok497 : planOK 6 g497 planS497 = true := by decide +kernel
def planS498 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok498 : planOK 6 g498 planS498 = true := by decide +kernel
def planS499 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok499 : planOK 6 g499 planS499 = true := by decide +kernel
def planS500 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 false,.aux 2 0 false]⟩
private theorem ok500 : planOK 6 g500 planS500 = true := by decide +kernel
def planS501 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok501 : planOK 6 g501 planS501 = true := by decide +kernel
def planS502 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 true]⟩
private theorem ok502 : planOK 6 g502 planS502 = true := by decide +kernel
def planS503 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok503 : planOK 6 g503 planS503 = true := by decide +kernel
def planS504 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok504 : planOK 6 g504 planS504 = true := by decide +kernel
def planS505 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok505 : planOK 6 g505 planS505 = true := by decide +kernel
def planS506 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok506 : planOK 6 g506 planS506 = true := by decide +kernel
def planS507 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok507 : planOK 6 g507 planS507 = true := by decide +kernel
def planS508 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok508 : planOK 6 g508 planS508 = true := by decide +kernel
def planS509 : Plan := ⟨0,1,1,[.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.aux 1 0 true]⟩
private theorem ok509 : planOK 6 g509 planS509 = true := by decide +kernel
def planS510 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok510 : planOK 6 g510 planS510 = true := by decide +kernel
def planS511 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok511 : planOK 6 g511 planS511 = true := by decide +kernel
theorem sym496 (T : Triangle) : part496.done (Solved 6 T (goal T 6)) :=
  (Book.pair 504 (Book.pair 500 (Book.pair 498 (Book.pair 497 (one1 T ok496) (one1 T ok497)) (Book.pair 499 (one1 T ok498) (one1 T ok499))) (Book.pair 502 (Book.pair 501 (one1 T ok500) (one1 T ok501)) (Book.pair 503 (one1 T ok502) (one1 T ok503)))) (Book.pair 508 (Book.pair 506 (Book.pair 505 (one1 T ok504) (one1 T ok505)) (Book.pair 507 (one1 T ok506) (one1 T ok507))) (Book.pair 510 (Book.pair 509 (one1 T ok508) (one1 T ok509)) (Book.pair 511 (one1 T ok510) (one1 T ok511)))))
def planS512 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok512 : planOK 6 g512 planS512 = true := by decide +kernel
def planS513 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok513 : planOK 6 g513 planS513 = true := by decide +kernel
def planS514 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok514 : planOK 6 g514 planS514 = true := by decide +kernel
def planS515 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok515 : planOK 6 g515 planS515 = true := by decide +kernel
def planS516 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok516 : planOK 6 g516 planS516 = true := by decide +kernel
def planS517 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok517 : planOK 6 g517 planS517 = true := by decide +kernel
def planS518 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok518 : planOK 6 g518 planS518 = true := by decide +kernel
def planS519 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok519 : planOK 6 g519 planS519 = true := by decide +kernel
def planS520 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok520 : planOK 6 g520 planS520 = true := by decide +kernel
def planS521 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok521 : planOK 6 g521 planS521 = true := by decide +kernel
def planS522 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok522 : planOK 6 g522 planS522 = true := by decide +kernel
def planS523 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok523 : planOK 6 g523 planS523 = true := by decide +kernel
def planS524 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok524 : planOK 6 g524 planS524 = true := by decide +kernel
def planS525 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok525 : planOK 6 g525 planS525 = true := by decide +kernel
def planS526 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok526 : planOK 6 g526 planS526 = true := by decide +kernel
def planS527 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok527 : planOK 6 g527 planS527 = true := by decide +kernel
theorem sym512 (T : Triangle) : part512.done (Solved 6 T (goal T 6)) :=
  (Book.pair 520 (Book.pair 516 (Book.pair 514 (Book.pair 513 (one1 T ok512) (one1 T ok513)) (Book.pair 515 (one1 T ok514) (one1 T ok515))) (Book.pair 518 (Book.pair 517 (one1 T ok516) (one1 T ok517)) (Book.pair 519 (one1 T ok518) (one1 T ok519)))) (Book.pair 524 (Book.pair 522 (Book.pair 521 (one1 T ok520) (one1 T ok521)) (Book.pair 523 (one1 T ok522) (one1 T ok523))) (Book.pair 526 (Book.pair 525 (one1 T ok524) (one1 T ok525)) (Book.pair 527 (one1 T ok526) (one1 T ok527)))))
def planS528 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok528 : planOK 6 g528 planS528 = true := by decide +kernel
def planS529 : Plan := ⟨0,0,1,[.root,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false,.aux 2 0 false]⟩
private theorem ok529 : planOK 6 g529 planS529 = true := by decide +kernel
def planS530 : Plan := ⟨2,3,0,[.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 1,.stem 0 0]⟩
private theorem ok530 : planOK 6 g530 planS530 = true := by decide +kernel
def planS531 : Plan := ⟨1,3,0,[.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 false]⟩
private theorem ok531 : planOK 6 g531 planS531 = true := by decide +kernel
def planS532 : Plan := ⟨2,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0]⟩
private theorem ok532 : planOK 6 g532 planS532 = true := by decide +kernel
def planS533 : Plan := ⟨2,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 1,.stem 0 0]⟩
private theorem ok533 : planOK 6 g533 planS533 = true := by decide +kernel
def planS534 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false]⟩
private theorem ok534 : planOK 6 g534 planS534 = true := by decide +kernel
def planS535 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 0 0 false]⟩
private theorem ok535 : planOK 6 g535 planS535 = true := by decide +kernel
def planS536 : Plan := ⟨2,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 1,.stem 0 0]⟩
private theorem ok536 : planOK 6 g536 planS536 = true := by decide +kernel
def planS537 : Plan := ⟨2,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 1,.stem 0 0]⟩
private theorem ok537 : planOK 6 g537 planS537 = true := by decide +kernel
def planS538 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 0 0 false]⟩
private theorem ok538 : planOK 6 g538 planS538 = true := by decide +kernel
def planS539 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 0 0 false]⟩
private theorem ok539 : planOK 6 g539 planS539 = true := by decide +kernel
def planS540 : Plan := ⟨1,3,0,[.root,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 0,.aux 1 2 false]⟩
private theorem ok540 : planOK 6 g540 planS540 = true := by decide +kernel
def planS541 : Plan := ⟨1,3,0,[.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 true]⟩
private theorem ok541 : planOK 6 g541 planS541 = true := by decide +kernel
def planS542 : Plan := ⟨1,3,0,[.root,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 1 1 false]⟩
private theorem ok542 : planOK 6 g542 planS542 = true := by decide +kernel
def planS543 : Plan := ⟨1,3,0,[.root,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false]⟩
private theorem ok543 : planOK 6 g543 planS543 = true := by decide +kernel
theorem sym528 (T : Triangle) : part528.done (Solved 6 T (goal T 6)) :=
  (Book.pair 536 (Book.pair 532 (Book.pair 530 (Book.pair 529 (one1 T ok528) (one1 T ok529)) (Book.pair 531 (one1 T ok530) (one1 T ok531))) (Book.pair 534 (Book.pair 533 (one1 T ok532) (one1 T ok533)) (Book.pair 535 (one1 T ok534) (one1 T ok535)))) (Book.pair 540 (Book.pair 538 (Book.pair 537 (one1 T ok536) (one1 T ok537)) (Book.pair 539 (one1 T ok538) (one1 T ok539))) (Book.pair 542 (Book.pair 541 (one1 T ok540) (one1 T ok541)) (Book.pair 543 (one1 T ok542) (one1 T ok543)))))
def planS544 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false]⟩
private theorem ok544 : planOK 6 g544 planS544 = true := by decide +kernel
def planS545 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true]⟩
private theorem ok545 : planOK 6 g545 planS545 = true := by decide +kernel
def planS546 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 1 false]⟩
private theorem ok546 : planOK 6 g546 planS546 = true := by decide +kernel
def planS547 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 1 0 false]⟩
private theorem ok547 : planOK 6 g547 planS547 = true := by decide +kernel
def planS548 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 0 0 true]⟩
private theorem ok548 : planOK 6 g548 planS548 = true := by decide +kernel
def planS549 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 1 1 false]⟩
private theorem ok549 : planOK 6 g549 planS549 = true := by decide +kernel
def planS550 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 true]⟩
private theorem ok550 : planOK 6 g550 planS550 = true := by decide +kernel
def planS551 : Plan := ⟨1,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 1 1 true]⟩
private theorem ok551 : planOK 6 g551 planS551 = true := by decide +kernel
def planS552 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 1 0 false]⟩
private theorem ok552 : planOK 6 g552 planS552 = true := by decide +kernel
def planS553 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 0 0 true]⟩
private theorem ok553 : planOK 6 g553 planS553 = true := by decide +kernel
def planS554 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 1 0 false]⟩
private theorem ok554 : planOK 6 g554 planS554 = true := by decide +kernel
def planS555 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 0 0 true]⟩
private theorem ok555 : planOK 6 g555 planS555 = true := by decide +kernel
def planS556 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 1 0 true]⟩
private theorem ok556 : planOK 6 g556 planS556 = true := by decide +kernel
def planS557 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 1 0 true]⟩
private theorem ok557 : planOK 6 g557 planS557 = true := by decide +kernel
def planS558 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 1 0 true]⟩
private theorem ok558 : planOK 6 g558 planS558 = true := by decide +kernel
def planS559 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 1 0 true]⟩
private theorem ok559 : planOK 6 g559 planS559 = true := by decide +kernel
theorem sym544 (T : Triangle) : part544.done (Solved 6 T (goal T 6)) :=
  (Book.pair 552 (Book.pair 548 (Book.pair 546 (Book.pair 545 (one1 T ok544) (one1 T ok545)) (Book.pair 547 (one1 T ok546) (one1 T ok547))) (Book.pair 550 (Book.pair 549 (one1 T ok548) (one1 T ok549)) (Book.pair 551 (one1 T ok550) (one1 T ok551)))) (Book.pair 556 (Book.pair 554 (Book.pair 553 (one1 T ok552) (one1 T ok553)) (Book.pair 555 (one1 T ok554) (one1 T ok555))) (Book.pair 558 (Book.pair 557 (one1 T ok556) (one1 T ok557)) (Book.pair 559 (one1 T ok558) (one1 T ok559)))))
def planS560 : Plan := ⟨1,1,0,[.root,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 1 0 true]⟩
private theorem ok560 : planOK 6 g560 planS560 = true := by decide +kernel
def planS561 : Plan := ⟨0,3,0,[.root,.stem 1 0,.stem 1 1,.stem 1 2,.aux 1 2 false,.aux 1 2 false]⟩
private theorem ok561 : planOK 6 g561 planS561 = true := by decide +kernel
def planS562 : Plan := ⟨0,3,0,[.root,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 false,.aux 1 2 false]⟩
private theorem ok562 : planOK 6 g562 planS562 = true := by decide +kernel
def planS563 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 0 false,.aux 1 2 false]⟩
private theorem ok563 : planOK 6 g563 planS563 = true := by decide +kernel
def planS564 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 2 false,.aux 1 1 false]⟩
private theorem ok564 : planOK 6 g564 planS564 = true := by decide +kernel
def planS565 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok565 : planOK 6 g565 planS565 = true := by decide +kernel
def planS566 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok566 : planOK 6 g566 planS566 = true := by decide +kernel
def planS567 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 1 false]⟩
private theorem ok567 : planOK 6 g567 planS567 = true := by decide +kernel
def planS568 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok568 : planOK 6 g568 planS568 = true := by decide +kernel
def planS569 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok569 : planOK 6 g569 planS569 = true := by decide +kernel
def planS570 : Plan := ⟨0,3,0,[.root,.stem 1 0,.stem 1 2,.stem 1 1,.aux 1 2 false,.aux 1 2 false]⟩
private theorem ok570 : planOK 6 g570 planS570 = true := by decide +kernel
def planS571 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 0,.stem 1 1,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok571 : planOK 6 g571 planS571 = true := by decide +kernel
def planS572 : Plan := ⟨0,3,0,[.root,.stem 1 2,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok572 : planOK 6 g572 planS572 = true := by decide +kernel
def planS573 : Plan := ⟨0,2,0,[.root,.stem 1 0,.stem 1 1,.aux 1 1 true,.aux 1 1 false,.aux 1 1 false]⟩
private theorem ok573 : planOK 6 g573 planS573 = true := by decide +kernel
def planS574 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 0 false]⟩
private theorem ok574 : planOK 6 g574 planS574 = true := by decide +kernel
def planS575 : Plan := ⟨0,2,0,[.root,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.aux 1 1 false]⟩
private theorem ok575 : planOK 6 g575 planS575 = true := by decide +kernel
theorem sym560 (T : Triangle) : part560.done (Solved 6 T (goal T 6)) :=
  (Book.pair 568 (Book.pair 564 (Book.pair 562 (Book.pair 561 (one1 T ok560) (one1 T ok561)) (Book.pair 563 (one1 T ok562) (one1 T ok563))) (Book.pair 566 (Book.pair 565 (one1 T ok564) (one1 T ok565)) (Book.pair 567 (one1 T ok566) (one1 T ok567)))) (Book.pair 572 (Book.pair 570 (Book.pair 569 (one1 T ok568) (one1 T ok569)) (Book.pair 571 (one1 T ok570) (one1 T ok571))) (Book.pair 574 (Book.pair 573 (one1 T ok572) (one1 T ok573)) (Book.pair 575 (one1 T ok574) (one1 T ok575)))))

end MelissenBridge.Graphs.C6
