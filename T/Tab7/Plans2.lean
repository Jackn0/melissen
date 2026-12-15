import T.Bills
import T.Tab7.Book

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C7
open Malfatti Coding Coding.Tab7
open MelissenBridge.Model MelissenBridge.Further
private def label384 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.stem 0 1,.stem 0 0]
private def right384 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.stem 0 1,.stem 0 0]
private theorem ok384 : backed 7 g384 label384 right384 = true := by decide +kernel
private def label385 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.stem 0 0,.aux 2 2 true]
private def right385 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.stem 0 0,.aux 2 0 true]
private theorem ok385 : backed 7 g385 label385 right385 = true := by decide +kernel
private def label386 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.stem 0 0,.aux 0 0 false]
private def right386 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.stem 0 0,.aux 0 0 true]
private theorem ok386 : backed 7 g386 label386 right386 = true := by decide +kernel
private def label387 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.stem 0 0,.aux 2 1 true]
private def right387 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.stem 0 0,.aux 2 0 true]
private theorem ok387 : backed 7 g387 label387 right387 = true := by decide +kernel
private def label388 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true]
private def right388 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.stem 0 0,.aux 2 0 true]
private theorem ok388 : backed 7 g388 label388 right388 = true := by decide +kernel
private def label389 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 2,.stem 1 0,.aux 2 2 true,.aux 2 2 true]
private def right389 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 2 2,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok389 : backed 7 g389 label389 right389 = true := by decide +kernel
private def label390 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 2 2 true,.aux 2 2 true]
private def right390 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok390 : backed 7 g390 label390 right390 = true := by decide +kernel
private def label391 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 2 true]
private def right391 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok391 : backed 7 g391 label391 right391 = true := by decide +kernel
private def label392 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 2 true,.aux 2 1 true]
private def right392 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok392 : backed 7 g392 label392 right392 = true := by decide +kernel
private def label393 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 1 true,.aux 2 1 true]
private def right393 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok393 : backed 7 g393 label393 right393 = true := by decide +kernel
private def label394 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true]
private def right394 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok394 : backed 7 g394 label394 right394 = true := by decide +kernel
private def label395 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 1 true]
private def right395 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok395 : backed 7 g395 label395 right395 = true := by decide +kernel
private def label396 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true]
private def right396 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok396 : backed 7 g396 label396 right396 = true := by decide +kernel
private def label397 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 true,.aux 2 1 true]
private def right397 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok397 : backed 7 g397 label397 right397 = true := by decide +kernel
private def label398 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 2 false,.stem 0 1,.stem 0 0]
private def right398 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.stem 0 1,.stem 0 0]
private theorem ok398 : backed 7 g398 label398 right398 = true := by decide +kernel
private def label399 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 1 false,.stem 0 1,.stem 0 0]
private def right399 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true,.stem 0 1,.stem 0 0]
private theorem ok399 : backed 7 g399 label399 right399 = true := by decide +kernel
theorem sym384 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part384.done (Solved 7 T B) :=
  (Book.pair 392 (Book.pair 388 (Book.pair 386 (Book.pair 385 (by_marks (by decide) h ok384) (by_marks (by decide) h ok385)) (Book.pair 387 (by_marks (by decide) h ok386) (by_marks (by decide) h ok387))) (Book.pair 390 (Book.pair 389 (by_marks (by decide) h ok388) (by_marks (by decide) h ok389)) (Book.pair 391 (by_marks (by decide) h ok390) (by_marks (by decide) h ok391)))) (Book.pair 396 (Book.pair 394 (Book.pair 393 (by_marks (by decide) h ok392) (by_marks (by decide) h ok393)) (Book.pair 395 (by_marks (by decide) h ok394) (by_marks (by decide) h ok395))) (Book.pair 398 (Book.pair 397 (by_marks (by decide) h ok396) (by_marks (by decide) h ok397)) (Book.pair 399 (by_marks (by decide) h ok398) (by_marks (by decide) h ok399)))))
private def label400 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 1,.stem 0 0]
private def right400 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 1,.stem 0 0]
private theorem ok400 : backed 7 g400 label400 right400 = true := by decide +kernel
private def label401 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 2 false,.stem 0 0,.aux 0 0 false]
private def right401 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok401 : backed 7 g401 label401 right401 = true := by decide +kernel
private def label402 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 2 false,.stem 0 0,.aux 2 2 true]
private def right402 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok402 : backed 7 g402 label402 right402 = true := by decide +kernel
private def label403 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 false,.stem 0 0,.aux 2 2 true]
private def right403 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok403 : backed 7 g403 label403 right403 = true := by decide +kernel
private def label404 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 2 false,.stem 0 0,.aux 2 0 true]
private def right404 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok404 : backed 7 g404 label404 right404 = true := by decide +kernel
private def label405 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 1 false,.stem 0 0,.aux 0 0 false]
private def right405 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok405 : backed 7 g405 label405 right405 = true := by decide +kernel
private def label406 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 2 false,.stem 0 0,.aux 2 1 true]
private def right406 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok406 : backed 7 g406 label406 right406 = true := by decide +kernel
private def label407 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 1 false,.stem 0 0,.aux 2 2 true]
private def right407 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok407 : backed 7 g407 label407 right407 = true := by decide +kernel
private def label408 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 1 false,.stem 0 0,.aux 2 1 true]
private def right408 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok408 : backed 7 g408 label408 right408 = true := by decide +kernel
private def label409 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 2 0 true]
private def right409 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok409 : backed 7 g409 label409 right409 = true := by decide +kernel
private def label410 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false]
private def right410 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok410 : backed 7 g410 label410 right410 = true := by decide +kernel
private def label411 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 2 1 true]
private def right411 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok411 : backed 7 g411 label411 right411 = true := by decide +kernel
private def label412 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 1 false,.stem 0 0,.aux 2 0 true]
private def right412 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok412 : backed 7 g412 label412 right412 = true := by decide +kernel
private def label413 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.stem 0 0,.aux 1 0 false]
private def right413 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.stem 0 0,.aux 1 0 true]
private theorem ok413 : backed 7 g413 label413 right413 = true := by decide +kernel
private def label414 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.stem 0 0,.aux 0 0 true]
private def right414 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.stem 0 0,.aux 0 0 true]
private theorem ok414 : backed 7 g414 label414 right414 = true := by decide +kernel
private def label415 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 2 2 true,.aux 1 0 false]
private def right415 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok415 : backed 7 g415 label415 right415 = true := by decide +kernel
theorem sym400 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part400.done (Solved 7 T B) :=
  (Book.pair 408 (Book.pair 404 (Book.pair 402 (Book.pair 401 (by_marks (by decide) h ok400) (by_marks (by decide) h ok401)) (Book.pair 403 (by_marks (by decide) h ok402) (by_marks (by decide) h ok403))) (Book.pair 406 (Book.pair 405 (by_marks (by decide) h ok404) (by_marks (by decide) h ok405)) (Book.pair 407 (by_marks (by decide) h ok406) (by_marks (by decide) h ok407)))) (Book.pair 412 (Book.pair 410 (Book.pair 409 (by_marks (by decide) h ok408) (by_marks (by decide) h ok409)) (Book.pair 411 (by_marks (by decide) h ok410) (by_marks (by decide) h ok411))) (Book.pair 414 (Book.pair 413 (by_marks (by decide) h ok412) (by_marks (by decide) h ok413)) (Book.pair 415 (by_marks (by decide) h ok414) (by_marks (by decide) h ok415)))))
private def label416 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 1 true,.aux 1 0 false]
private def right416 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok416 : backed 7 g416 label416 right416 = true := by decide +kernel
private def label417 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 false]
private def right417 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok417 : backed 7 g417 label417 right417 = true := by decide +kernel
private def label418 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 2 2 true,.aux 2 2 true]
private def right418 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok418 : backed 7 g418 label418 right418 = true := by decide +kernel
private def label419 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 1 true,.aux 2 1 true]
private def right419 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok419 : backed 7 g419 label419 right419 = true := by decide +kernel
private def label420 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 true]
private def right420 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok420 : backed 7 g420 label420 right420 = true := by decide +kernel
private def label421 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 2 false,.stem 0 0,.aux 0 0 true]
private def right421 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok421 : backed 7 g421 label421 right421 = true := by decide +kernel
private def label422 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 1 false,.stem 0 0,.aux 0 0 true]
private def right422 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok422 : backed 7 g422 label422 right422 = true := by decide +kernel
private def label423 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private def right423 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok423 : backed 7 g423 label423 right423 = true := by decide +kernel
private def label424 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 2 false,.stem 0 0,.aux 2 2 false]
private def right424 : List Mark := [.root,.stem 2 0,.stem 2 2,.stem 2 1,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok424 : backed 7 g424 label424 right424 = true := by decide +kernel
private def label425 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 1 false,.stem 0 0,.aux 2 1 false]
private def right425 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok425 : backed 7 g425 label425 right425 = true := by decide +kernel
private def label426 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 false,.stem 0 0,.aux 2 0 false]
private def right426 : List Mark := [.root,.stem 2 2,.stem 2 1,.stem 2 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok426 : backed 7 g426 label426 right426 = true := by decide +kernel
private def label427 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]
private def right427 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok427 : backed 7 g427 label427 right427 = true := by decide +kernel
private def label428 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]
private def right428 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok428 : backed 7 g428 label428 right428 = true := by decide +kernel
private def label429 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]
private def right429 : List Mark := [.root,.stem 2 2,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok429 : backed 7 g429 label429 right429 = true := by decide +kernel
private def label430 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0]
private def right430 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 1,.stem 0 0]
private theorem ok430 : backed 7 g430 label430 right430 = true := by decide +kernel
private def label431 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 2 0 true]
private def right431 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 2 0 true]
private theorem ok431 : backed 7 g431 label431 right431 = true := by decide +kernel
theorem sym416 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part416.done (Solved 7 T B) :=
  (Book.pair 424 (Book.pair 420 (Book.pair 418 (Book.pair 417 (by_marks (by decide) h ok416) (by_marks (by decide) h ok417)) (Book.pair 419 (by_marks (by decide) h ok418) (by_marks (by decide) h ok419))) (Book.pair 422 (Book.pair 421 (by_marks (by decide) h ok420) (by_marks (by decide) h ok421)) (Book.pair 423 (by_marks (by decide) h ok422) (by_marks (by decide) h ok423)))) (Book.pair 428 (Book.pair 426 (Book.pair 425 (by_marks (by decide) h ok424) (by_marks (by decide) h ok425)) (Book.pair 427 (by_marks (by decide) h ok426) (by_marks (by decide) h ok427))) (Book.pair 430 (Book.pair 429 (by_marks (by decide) h ok428) (by_marks (by decide) h ok429)) (Book.pair 431 (by_marks (by decide) h ok430) (by_marks (by decide) h ok431)))))
private def label432 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 false]
private def right432 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true]
private theorem ok432 : backed 7 g432 label432 right432 = true := by decide +kernel
private def label433 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 2 1 true]
private def right433 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 2 0 true]
private theorem ok433 : backed 7 g433 label433 right433 = true := by decide +kernel
private def label434 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 1 1,.stem 1 0,.aux 2 1 true,.aux 2 1 true]
private def right434 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok434 : backed 7 g434 label434 right434 = true := by decide +kernel
private def label435 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 true]
private def right435 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok435 : backed 7 g435 label435 right435 = true := by decide +kernel
private def label436 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 1 true]
private def right436 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok436 : backed 7 g436 label436 right436 = true := by decide +kernel
private def label437 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 true]
private def right437 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok437 : backed 7 g437 label437 right437 = true := by decide +kernel
private def label438 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 1 true,.aux 2 1 true]
private def right438 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok438 : backed 7 g438 label438 right438 = true := by decide +kernel
private def label439 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 1,.stem 0 0]
private def right439 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 1,.stem 0 0]
private theorem ok439 : backed 7 g439 label439 right439 = true := by decide +kernel
private def label440 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0]
private def right440 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0]
private theorem ok440 : backed 7 g440 label440 right440 = true := by decide +kernel
private def label441 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 false,.stem 0 1,.stem 0 0]
private def right441 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 1,.stem 0 0]
private theorem ok441 : backed 7 g441 label441 right441 = true := by decide +kernel
private def label442 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 2 0 true]
private def right442 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok442 : backed 7 g442 label442 right442 = true := by decide +kernel
private def label443 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false]
private def right443 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok443 : backed 7 g443 label443 right443 = true := by decide +kernel
private def label444 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true]
private def right444 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true]
private theorem ok444 : backed 7 g444 label444 right444 = true := by decide +kernel
private def label445 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false]
private def right445 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok445 : backed 7 g445 label445 right445 = true := by decide +kernel
private def label446 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 2 1 true]
private def right446 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok446 : backed 7 g446 label446 right446 = true := by decide +kernel
private def label447 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 1 true]
private def right447 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true]
private theorem ok447 : backed 7 g447 label447 right447 = true := by decide +kernel
theorem sym432 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part432.done (Solved 7 T B) :=
  (Book.pair 440 (Book.pair 436 (Book.pair 434 (Book.pair 433 (by_marks (by decide) h ok432) (by_marks (by decide) h ok433)) (Book.pair 435 (by_marks (by decide) h ok434) (by_marks (by decide) h ok435))) (Book.pair 438 (Book.pair 437 (by_marks (by decide) h ok436) (by_marks (by decide) h ok437)) (Book.pair 439 (by_marks (by decide) h ok438) (by_marks (by decide) h ok439)))) (Book.pair 444 (Book.pair 442 (Book.pair 441 (by_marks (by decide) h ok440) (by_marks (by decide) h ok441)) (Book.pair 443 (by_marks (by decide) h ok442) (by_marks (by decide) h ok443))) (Book.pair 446 (Book.pair 445 (by_marks (by decide) h ok444) (by_marks (by decide) h ok445)) (Book.pair 447 (by_marks (by decide) h ok446) (by_marks (by decide) h ok447)))))
private def label448 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 false,.stem 0 0,.aux 2 0 true]
private def right448 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok448 : backed 7 g448 label448 right448 = true := by decide +kernel
private def label449 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 false,.stem 0 0,.aux 0 0 false]
private def right449 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok449 : backed 7 g449 label449 right449 = true := by decide +kernel
private def label450 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 false,.stem 0 0,.aux 2 1 true]
private def right450 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok450 : backed 7 g450 label450 right450 = true := by decide +kernel
private def label451 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 2 1 true,.aux 2 1 true]
private def right451 : List Mark := [.root,.stem 2 0,.stem 2 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok451 : backed 7 g451 label451 right451 = true := by decide +kernel
private def label452 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 true]
private def right452 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok452 : backed 7 g452 label452 right452 = true := by decide +kernel
private def label453 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 1 true]
private def right453 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok453 : backed 7 g453 label453 right453 = true := by decide +kernel
private def label454 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 true]
private def right454 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok454 : backed 7 g454 label454 right454 = true := by decide +kernel
private def label455 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 1 true,.aux 2 1 true]
private def right455 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok455 : backed 7 g455 label455 right455 = true := by decide +kernel
private def label456 : List Mark := [.root,.stem 2 0,.stem 2 1,.aux 2 1 false,.aux 2 1 false,.stem 0 1,.stem 0 0]
private def right456 : List Mark := [.root,.stem 2 0,.stem 2 1,.aux 2 0 true,.aux 2 0 false,.stem 0 1,.stem 0 0]
private theorem ok456 : backed 7 g456 label456 right456 = true := by decide +kernel
private def label457 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 1,.stem 0 0]
private def right457 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 1,.stem 0 0]
private theorem ok457 : backed 7 g457 label457 right457 = true := by decide +kernel
private def label458 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 1 false,.stem 0 1,.stem 0 0]
private def right458 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 1,.stem 0 0]
private theorem ok458 : backed 7 g458 label458 right458 = true := by decide +kernel
private def label459 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 1,.stem 0 0]
private def right459 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 1,.stem 0 0]
private theorem ok459 : backed 7 g459 label459 right459 = true := by decide +kernel
private def label460 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.aux 2 1 false,.stem 0 1,.stem 0 0]
private def right460 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 1,.stem 0 0]
private theorem ok460 : backed 7 g460 label460 right460 = true := by decide +kernel
private def label461 : List Mark := [.root,.stem 2 0,.stem 2 1,.aux 2 1 false,.aux 2 1 false,.stem 0 0,.aux 0 0 false]
private def right461 : List Mark := [.root,.stem 2 0,.stem 2 1,.aux 2 0 true,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok461 : backed 7 g461 label461 right461 = true := by decide +kernel
private def label462 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 0 0 false]
private def right462 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok462 : backed 7 g462 label462 right462 = true := by decide +kernel
private def label463 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 1 false,.stem 0 0,.aux 0 0 false]
private def right463 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok463 : backed 7 g463 label463 right463 = true := by decide +kernel
theorem sym448 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part448.done (Solved 7 T B) :=
  (Book.pair 456 (Book.pair 452 (Book.pair 450 (Book.pair 449 (by_marks (by decide) h ok448) (by_marks (by decide) h ok449)) (Book.pair 451 (by_marks (by decide) h ok450) (by_marks (by decide) h ok451))) (Book.pair 454 (Book.pair 453 (by_marks (by decide) h ok452) (by_marks (by decide) h ok453)) (Book.pair 455 (by_marks (by decide) h ok454) (by_marks (by decide) h ok455)))) (Book.pair 460 (Book.pair 458 (Book.pair 457 (by_marks (by decide) h ok456) (by_marks (by decide) h ok457)) (Book.pair 459 (by_marks (by decide) h ok458) (by_marks (by decide) h ok459))) (Book.pair 462 (Book.pair 461 (by_marks (by decide) h ok460) (by_marks (by decide) h ok461)) (Book.pair 463 (by_marks (by decide) h ok462) (by_marks (by decide) h ok463)))))
private def label464 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 0 0 false]
private def right464 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok464 : backed 7 g464 label464 right464 = true := by decide +kernel
private def label465 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.aux 2 1 false,.stem 0 0,.aux 0 0 false]
private def right465 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok465 : backed 7 g465 label465 right465 = true := by decide +kernel
private def label466 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false]
private def right466 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true]
private theorem ok466 : backed 7 g466 label466 right466 = true := by decide +kernel
private def label467 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true]
private def right467 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 0 0 true]
private theorem ok467 : backed 7 g467 label467 right467 = true := by decide +kernel
private def label468 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 1 false]
private def right468 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true]
private theorem ok468 : backed 7 g468 label468 right468 = true := by decide +kernel
private def label469 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 false]
private def right469 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok469 : backed 7 g469 label469 right469 = true := by decide +kernel
private def label470 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 1 false]
private def right470 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok470 : backed 7 g470 label470 right470 = true := by decide +kernel
private def label471 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 1 true,.aux 1 0 false]
private def right471 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok471 : backed 7 g471 label471 right471 = true := by decide +kernel
private def label472 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 1 true,.aux 1 1 false]
private def right472 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok472 : backed 7 g472 label472 right472 = true := by decide +kernel
private def label473 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 true]
private def right473 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok473 : backed 7 g473 label473 right473 = true := by decide +kernel
private def label474 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 1 true,.aux 2 1 true]
private def right474 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false]
private theorem ok474 : backed 7 g474 label474 right474 = true := by decide +kernel
private def label475 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 1 0 false]
private def right475 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 1 0 true]
private theorem ok475 : backed 7 g475 label475 right475 = true := by decide +kernel
private def label476 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private def right476 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok476 : backed 7 g476 label476 right476 = true := by decide +kernel
private def label477 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private def right477 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok477 : backed 7 g477 label477 right477 = true := by decide +kernel
private def label478 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private def right478 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok478 : backed 7 g478 label478 right478 = true := by decide +kernel
private def label479 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 false,.stem 0 0,.aux 1 0 false]
private def right479 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 1 0 true]
private theorem ok479 : backed 7 g479 label479 right479 = true := by decide +kernel
theorem sym464 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part464.done (Solved 7 T B) :=
  (Book.pair 472 (Book.pair 468 (Book.pair 466 (Book.pair 465 (by_marks (by decide) h ok464) (by_marks (by decide) h ok465)) (Book.pair 467 (by_marks (by decide) h ok466) (by_marks (by decide) h ok467))) (Book.pair 470 (Book.pair 469 (by_marks (by decide) h ok468) (by_marks (by decide) h ok469)) (Book.pair 471 (by_marks (by decide) h ok470) (by_marks (by decide) h ok471)))) (Book.pair 476 (Book.pair 474 (Book.pair 473 (by_marks (by decide) h ok472) (by_marks (by decide) h ok473)) (Book.pair 475 (by_marks (by decide) h ok474) (by_marks (by decide) h ok475))) (Book.pair 478 (Book.pair 477 (by_marks (by decide) h ok476) (by_marks (by decide) h ok477)) (Book.pair 479 (by_marks (by decide) h ok478) (by_marks (by decide) h ok479)))))
private def label480 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 false,.stem 0 0,.aux 0 0 true]
private def right480 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok480 : backed 7 g480 label480 right480 = true := by decide +kernel
private def label481 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 2 0 false]
private def right481 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok481 : backed 7 g481 label481 right481 = true := by decide +kernel
private def label482 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 true]
private def right482 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok482 : backed 7 g482 label482 right482 = true := by decide +kernel
private def label483 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 false,.stem 0 0,.aux 2 1 false]
private def right483 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok483 : backed 7 g483 label483 right483 = true := by decide +kernel
private def label484 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 true,.aux 1 0 false]
private def right484 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok484 : backed 7 g484 label484 right484 = true := by decide +kernel
private def label485 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 1 0 false]
private def right485 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 1 0 false]
private theorem ok485 : backed 7 g485 label485 right485 = true := by decide +kernel
private def label486 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 1 true,.aux 1 0 false]
private def right486 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok486 : backed 7 g486 label486 right486 = true := by decide +kernel
private def label487 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 1 true,.aux 1 0 false]
private def right487 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 1 0 false]
private theorem ok487 : backed 7 g487 label487 right487 = true := by decide +kernel
private def label488 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 false,.aux 2 0 true,.aux 1 0 false]
private def right488 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok488 : backed 7 g488 label488 right488 = true := by decide +kernel
private def label489 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 false,.aux 2 1 true,.aux 1 0 false]
private def right489 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok489 : backed 7 g489 label489 right489 = true := by decide +kernel
private def label490 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 true]
private def right490 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok490 : backed 7 g490 label490 right490 = true := by decide +kernel
private def label491 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 1 0 true]
private def right491 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 1 0 false]
private theorem ok491 : backed 7 g491 label491 right491 = true := by decide +kernel
private def label492 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 1 true,.aux 1 0 true]
private def right492 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 1 0 false]
private theorem ok492 : backed 7 g492 label492 right492 = true := by decide +kernel
private def label493 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 1 true,.aux 2 1 true]
private def right493 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok493 : backed 7 g493 label493 right493 = true := by decide +kernel
private def label494 : List Mark := [.root,.stem 2 0,.stem 2 1,.aux 2 1 false,.aux 2 1 false,.stem 0 0,.aux 0 0 true]
private def right494 : List Mark := [.root,.stem 2 0,.stem 2 1,.aux 2 0 true,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok494 : backed 7 g494 label494 right494 = true := by decide +kernel
private def label495 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private def right495 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok495 : backed 7 g495 label495 right495 = true := by decide +kernel
theorem sym480 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part480.done (Solved 7 T B) :=
  (Book.pair 488 (Book.pair 484 (Book.pair 482 (Book.pair 481 (by_marks (by decide) h ok480) (by_marks (by decide) h ok481)) (Book.pair 483 (by_marks (by decide) h ok482) (by_marks (by decide) h ok483))) (Book.pair 486 (Book.pair 485 (by_marks (by decide) h ok484) (by_marks (by decide) h ok485)) (Book.pair 487 (by_marks (by decide) h ok486) (by_marks (by decide) h ok487)))) (Book.pair 492 (Book.pair 490 (Book.pair 489 (by_marks (by decide) h ok488) (by_marks (by decide) h ok489)) (Book.pair 491 (by_marks (by decide) h ok490) (by_marks (by decide) h ok491))) (Book.pair 494 (Book.pair 493 (by_marks (by decide) h ok492) (by_marks (by decide) h ok493)) (Book.pair 495 (by_marks (by decide) h ok494) (by_marks (by decide) h ok495)))))
private def label496 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 1 false,.stem 0 0,.aux 0 0 true]
private def right496 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok496 : backed 7 g496 label496 right496 = true := by decide +kernel
private def label497 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private def right497 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok497 : backed 7 g497 label497 right497 = true := by decide +kernel
private def label498 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 1 false,.aux 2 1 false,.stem 0 0,.aux 0 0 true]
private def right498 : List Mark := [.root,.stem 2 1,.stem 2 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok498 : backed 7 g498 label498 right498 = true := by decide +kernel
private def label499 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 1 1,.aux 1 1 false,.aux 1 1 false]
private def right499 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.stem 1 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok499 : backed 7 g499 label499 right499 = true := by decide +kernel
private def label500 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]
private def right500 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok500 : backed 7 g500 label500 right500 = true := by decide +kernel
private def label501 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 1 false]
private def right501 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok501 : backed 7 g501 label501 right501 = true := by decide +kernel
private def label502 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]
private def right502 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok502 : backed 7 g502 label502 right502 = true := by decide +kernel
private def label503 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 false,.aux 1 1 false]
private def right503 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok503 : backed 7 g503 label503 right503 = true := by decide +kernel
private def label504 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 false,.aux 1 0 false]
private def right504 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok504 : backed 7 g504 label504 right504 = true := by decide +kernel
private def label505 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 false,.aux 1 1 false]
private def right505 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 1 0 false]
private theorem ok505 : backed 7 g505 label505 right505 = true := by decide +kernel
private def label506 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 false,.aux 1 0 false]
private def right506 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok506 : backed 7 g506 label506 right506 = true := by decide +kernel
private def label507 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 false,.aux 1 0 false]
private def right507 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok507 : backed 7 g507 label507 right507 = true := by decide +kernel
private def label508 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 false,.aux 1 0 false,.aux 1 0 false]
private def right508 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok508 : backed 7 g508 label508 right508 = true := by decide +kernel
private def label509 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 false,.aux 1 0 false,.aux 1 0 false]
private def right509 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok509 : backed 7 g509 label509 right509 = true := by decide +kernel
private def label510 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 false,.aux 2 0 false]
private def right510 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 2 0 false]
private theorem ok510 : backed 7 g510 label510 right510 = true := by decide +kernel
private def label511 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 false,.aux 1 0 false]
private def right511 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok511 : backed 7 g511 label511 right511 = true := by decide +kernel
theorem sym496 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part496.done (Solved 7 T B) :=
  (Book.pair 504 (Book.pair 500 (Book.pair 498 (Book.pair 497 (by_marks (by decide) h ok496) (by_marks (by decide) h ok497)) (Book.pair 499 (by_marks (by decide) h ok498) (by_marks (by decide) h ok499))) (Book.pair 502 (Book.pair 501 (by_marks (by decide) h ok500) (by_marks (by decide) h ok501)) (Book.pair 503 (by_marks (by decide) h ok502) (by_marks (by decide) h ok503)))) (Book.pair 508 (Book.pair 506 (Book.pair 505 (by_marks (by decide) h ok504) (by_marks (by decide) h ok505)) (Book.pair 507 (by_marks (by decide) h ok506) (by_marks (by decide) h ok507))) (Book.pair 510 (Book.pair 509 (by_marks (by decide) h ok508) (by_marks (by decide) h ok509)) (Book.pair 511 (by_marks (by decide) h ok510) (by_marks (by decide) h ok511)))))
private def label512 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 false,.aux 1 0 false,.aux 1 0 false]
private def right512 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok512 : backed 7 g512 label512 right512 = true := by decide +kernel
private def label513 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 1 false,.aux 1 0 false,.aux 2 1 false]
private def right513 : List Mark := [.root,.stem 2 1,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.aux 2 0 false]
private theorem ok513 : backed 7 g513 label513 right513 = true := by decide +kernel
private def label514 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 1,.stem 0 0]
private def right514 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 1,.stem 0 0]
private theorem ok514 : backed 7 g514 label514 right514 = true := by decide +kernel
private def label515 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 2 0 true]
private def right515 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 2 0 true]
private theorem ok515 : backed 7 g515 label515 right515 = true := by decide +kernel
private def label516 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 false]
private def right516 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 true]
private theorem ok516 : backed 7 g516 label516 right516 = true := by decide +kernel
private def label517 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 true,.aux 2 0 true]
private def right517 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok517 : backed 7 g517 label517 right517 = true := by decide +kernel
private def label518 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 true,.aux 2 0 true]
private def right518 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok518 : backed 7 g518 label518 right518 = true := by decide +kernel
private def label519 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.stem 0 1,.stem 0 0]
private def right519 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.stem 0 1,.stem 0 0]
private theorem ok519 : backed 7 g519 label519 right519 = true := by decide +kernel
private def label520 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0]
private def right520 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0]
private theorem ok520 : backed 7 g520 label520 right520 = true := by decide +kernel
private def label521 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 1,.stem 0 0]
private def right521 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 1,.stem 0 0]
private theorem ok521 : backed 7 g521 label521 right521 = true := by decide +kernel
private def label522 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 2 0 true]
private def right522 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok522 : backed 7 g522 label522 right522 = true := by decide +kernel
private def label523 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 0 0 false]
private def right523 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok523 : backed 7 g523 label523 right523 = true := by decide +kernel
private def label524 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true]
private def right524 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true]
private theorem ok524 : backed 7 g524 label524 right524 = true := by decide +kernel
private def label525 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 false]
private def right525 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok525 : backed 7 g525 label525 right525 = true := by decide +kernel
private def label526 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 2 0 true]
private def right526 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 2 0 true]
private theorem ok526 : backed 7 g526 label526 right526 = true := by decide +kernel
private def label527 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 0 0 false]
private def right527 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok527 : backed 7 g527 label527 right527 = true := by decide +kernel
theorem sym512 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part512.done (Solved 7 T B) :=
  (Book.pair 520 (Book.pair 516 (Book.pair 514 (Book.pair 513 (by_marks (by decide) h ok512) (by_marks (by decide) h ok513)) (Book.pair 515 (by_marks (by decide) h ok514) (by_marks (by decide) h ok515))) (Book.pair 518 (Book.pair 517 (by_marks (by decide) h ok516) (by_marks (by decide) h ok517)) (Book.pair 519 (by_marks (by decide) h ok518) (by_marks (by decide) h ok519)))) (Book.pair 524 (Book.pair 522 (Book.pair 521 (by_marks (by decide) h ok520) (by_marks (by decide) h ok521)) (Book.pair 523 (by_marks (by decide) h ok522) (by_marks (by decide) h ok523))) (Book.pair 526 (Book.pair 525 (by_marks (by decide) h ok524) (by_marks (by decide) h ok525)) (Book.pair 527 (by_marks (by decide) h ok526) (by_marks (by decide) h ok527)))))
private def label528 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 true]
private def right528 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok528 : backed 7 g528 label528 right528 = true := by decide +kernel
private def label529 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 true]
private def right529 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok529 : backed 7 g529 label529 right529 = true := by decide +kernel
private def label530 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 2 0 true,.aux 2 0 true]
private def right530 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok530 : backed 7 g530 label530 right530 = true := by decide +kernel
private def label531 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 2 0 true,.aux 2 0 true]
private def right531 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok531 : backed 7 g531 label531 right531 = true := by decide +kernel
private def label532 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.stem 0 1,.stem 0 0]
private def right532 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.stem 0 1,.stem 0 0]
private theorem ok532 : backed 7 g532 label532 right532 = true := by decide +kernel
private def label533 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.stem 0 1,.stem 0 0]
private def right533 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.stem 0 1,.stem 0 0]
private theorem ok533 : backed 7 g533 label533 right533 = true := by decide +kernel
private def label534 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 1,.stem 0 0]
private def right534 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 1,.stem 0 0]
private theorem ok534 : backed 7 g534 label534 right534 = true := by decide +kernel
private def label535 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.stem 0 1,.stem 0 0]
private def right535 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.stem 0 1,.stem 0 0]
private theorem ok535 : backed 7 g535 label535 right535 = true := by decide +kernel
private def label536 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 1,.stem 0 0]
private def right536 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 1,.stem 0 0]
private theorem ok536 : backed 7 g536 label536 right536 = true := by decide +kernel
private def label537 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.stem 0 0,.aux 2 0 true]
private def right537 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok537 : backed 7 g537 label537 right537 = true := by decide +kernel
private def label538 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.stem 0 0,.aux 0 0 false]
private def right538 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok538 : backed 7 g538 label538 right538 = true := by decide +kernel
private def label539 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 0 0 false]
private def right539 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok539 : backed 7 g539 label539 right539 = true := by decide +kernel
private def label540 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 2 0 true]
private def right540 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0,.aux 2 0 true]
private theorem ok540 : backed 7 g540 label540 right540 = true := by decide +kernel
private def label541 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 0 0 false]
private def right541 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok541 : backed 7 g541 label541 right541 = true := by decide +kernel
private def label542 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 2 0 false,.stem 0 0,.aux 0 0 false]
private def right542 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok542 : backed 7 g542 label542 right542 = true := by decide +kernel
private def label543 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 2 0 true]
private def right543 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0,.aux 2 0 true]
private theorem ok543 : backed 7 g543 label543 right543 = true := by decide +kernel
theorem sym528 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part528.done (Solved 7 T B) :=
  (Book.pair 536 (Book.pair 532 (Book.pair 530 (Book.pair 529 (by_marks (by decide) h ok528) (by_marks (by decide) h ok529)) (Book.pair 531 (by_marks (by decide) h ok530) (by_marks (by decide) h ok531))) (Book.pair 534 (Book.pair 533 (by_marks (by decide) h ok532) (by_marks (by decide) h ok533)) (Book.pair 535 (by_marks (by decide) h ok534) (by_marks (by decide) h ok535)))) (Book.pair 540 (Book.pair 538 (Book.pair 537 (by_marks (by decide) h ok536) (by_marks (by decide) h ok537)) (Book.pair 539 (by_marks (by decide) h ok538) (by_marks (by decide) h ok539))) (Book.pair 542 (Book.pair 541 (by_marks (by decide) h ok540) (by_marks (by decide) h ok541)) (Book.pair 543 (by_marks (by decide) h ok542) (by_marks (by decide) h ok543)))))
private def label544 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 true,.stem 0 0,.aux 0 0 false]
private def right544 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 1 0 true,.aux 1 0 false,.stem 0 0,.aux 0 0 true]
private theorem ok544 : backed 7 g544 label544 right544 = true := by decide +kernel
private def label545 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 0,.aux 1 2 false]
private def right545 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.stem 0 0,.aux 1 0 true]
private theorem ok545 : backed 7 g545 label545 right545 = true := by decide +kernel
private def label546 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 true]
private def right546 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 0 0 true]
private theorem ok546 : backed 7 g546 label546 right546 = true := by decide +kernel
private def label547 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 1 1 false]
private def right547 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.stem 0 0,.aux 1 0 true]
private theorem ok547 : backed 7 g547 label547 right547 = true := by decide +kernel
private def label548 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 false]
private def right548 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.stem 0 0,.aux 1 0 true]
private theorem ok548 : backed 7 g548 label548 right548 = true := by decide +kernel
private def label549 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 2 0 true,.aux 1 2 false]
private def right549 : List Mark := [.root,.stem 2 0,.stem 1 0,.stem 1 2,.stem 1 1,.aux 2 0 true,.aux 1 0 true]
private theorem ok549 : backed 7 g549 label549 right549 = true := by decide +kernel
private def label550 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 true,.aux 1 1 false]
private def right550 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 true,.aux 1 0 true]
private theorem ok550 : backed 7 g550 label550 right550 = true := by decide +kernel
private def label551 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 false]
private def right551 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 1 0 true]
private theorem ok551 : backed 7 g551 label551 right551 = true := by decide +kernel
private def label552 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 true,.aux 2 0 true]
private def right552 : List Mark := [.root,.stem 2 0,.stem 1 2,.stem 1 0,.stem 1 1,.aux 2 0 true,.aux 2 0 false]
private theorem ok552 : backed 7 g552 label552 right552 = true := by decide +kernel
private def label553 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 1 0 false]
private def right553 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 1 0 true]
private theorem ok553 : backed 7 g553 label553 right553 = true := by decide +kernel
private def label554 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 0 0 true]
private def right554 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok554 : backed 7 g554 label554 right554 = true := by decide +kernel
private def label555 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private def right555 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok555 : backed 7 g555 label555 right555 = true := by decide +kernel
private def label556 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private def right556 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok556 : backed 7 g556 label556 right556 = true := by decide +kernel
private def label557 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 1 1 false]
private def right557 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 1 0 true]
private theorem ok557 : backed 7 g557 label557 right557 = true := by decide +kernel
private def label558 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 1 false]
private def right558 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok558 : backed 7 g558 label558 right558 = true := by decide +kernel
private def label559 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 1 0 false]
private def right559 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok559 : backed 7 g559 label559 right559 = true := by decide +kernel
theorem sym544 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part544.done (Solved 7 T B) :=
  (Book.pair 552 (Book.pair 548 (Book.pair 546 (Book.pair 545 (by_marks (by decide) h ok544) (by_marks (by decide) h ok545)) (Book.pair 547 (by_marks (by decide) h ok546) (by_marks (by decide) h ok547))) (Book.pair 550 (Book.pair 549 (by_marks (by decide) h ok548) (by_marks (by decide) h ok549)) (Book.pair 551 (by_marks (by decide) h ok550) (by_marks (by decide) h ok551)))) (Book.pair 556 (Book.pair 554 (Book.pair 553 (by_marks (by decide) h ok552) (by_marks (by decide) h ok553)) (Book.pair 555 (by_marks (by decide) h ok554) (by_marks (by decide) h ok555))) (Book.pair 558 (Book.pair 557 (by_marks (by decide) h ok556) (by_marks (by decide) h ok557)) (Book.pair 559 (by_marks (by decide) h ok558) (by_marks (by decide) h ok559)))))
private def label560 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 0 0 true]
private def right560 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 0 0 true]
private theorem ok560 : backed 7 g560 label560 right560 = true := by decide +kernel
private def label561 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 1 1 false]
private def right561 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok561 : backed 7 g561 label561 right561 = true := by decide +kernel
private def label562 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.stem 0 0,.aux 2 0 false]
private def right562 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.stem 0 0,.aux 2 0 false]
private theorem ok562 : backed 7 g562 label562 right562 = true := by decide +kernel
private def label563 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 true]
private def right563 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok563 : backed 7 g563 label563 right563 = true := by decide +kernel
private def label564 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.stem 0 0,.aux 1 1 true]
private def right564 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok564 : backed 7 g564 label564 right564 = true := by decide +kernel
private def label565 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 2 0 true,.aux 1 0 false]
private def right565 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok565 : backed 7 g565 label565 right565 = true := by decide +kernel
private def label566 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 1 0 false]
private def right566 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 1 0 false]
private theorem ok566 : backed 7 g566 label566 right566 = true := by decide +kernel
private def label567 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 false,.aux 2 0 true,.aux 1 1 false]
private def right567 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 2 0 true,.aux 2 0 false,.aux 1 0 true]
private theorem ok567 : backed 7 g567 label567 right567 = true := by decide +kernel
private def label568 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 1 1 false]
private def right568 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 1 0 false]
private theorem ok568 : backed 7 g568 label568 right568 = true := by decide +kernel
private def label569 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 2 0 true,.aux 1 0 false]
private def right569 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 1 0 false]
private theorem ok569 : backed 7 g569 label569 right569 = true := by decide +kernel
private def label570 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 2 0 true,.aux 1 1 false]
private def right570 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 1 0 false]
private theorem ok570 : backed 7 g570 label570 right570 = true := by decide +kernel
private def label571 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 true]
private def right571 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok571 : backed 7 g571 label571 right571 = true := by decide +kernel
private def label572 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 1 0 true]
private def right572 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 1 0 false]
private theorem ok572 : backed 7 g572 label572 right572 = true := by decide +kernel
private def label573 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 2 0 true,.aux 2 0 true]
private def right573 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 2 0 false]
private theorem ok573 : backed 7 g573 label573 right573 = true := by decide +kernel
private def label574 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 1 true,.aux 2 0 true,.aux 1 1 true]
private def right574 : List Mark := [.root,.stem 2 0,.stem 1 1,.stem 1 0,.aux 1 0 true,.aux 2 0 true,.aux 1 0 false]
private theorem ok574 : backed 7 g574 label574 right574 = true := by decide +kernel
private def label575 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 false,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private def right575 : List Mark := [.root,.stem 2 0,.stem 1 0,.aux 2 0 true,.aux 1 0 true,.stem 0 0,.aux 1 0 false]
private theorem ok575 : backed 7 g575 label575 right575 = true := by decide +kernel
theorem sym560 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part560.done (Solved 7 T B) :=
  (Book.pair 568 (Book.pair 564 (Book.pair 562 (Book.pair 561 (by_marks (by decide) h ok560) (by_marks (by decide) h ok561)) (Book.pair 563 (by_marks (by decide) h ok562) (by_marks (by decide) h ok563))) (Book.pair 566 (Book.pair 565 (by_marks (by decide) h ok564) (by_marks (by decide) h ok565)) (Book.pair 567 (by_marks (by decide) h ok566) (by_marks (by decide) h ok567)))) (Book.pair 572 (Book.pair 570 (Book.pair 569 (by_marks (by decide) h ok568) (by_marks (by decide) h ok569)) (Book.pair 571 (by_marks (by decide) h ok570) (by_marks (by decide) h ok571))) (Book.pair 574 (Book.pair 573 (by_marks (by decide) h ok572) (by_marks (by decide) h ok573)) (Book.pair 575 (by_marks (by decide) h ok574) (by_marks (by decide) h ok575)))))

end MelissenBridge.Graphs.C7
