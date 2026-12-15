import Six.Tab6.Book
import Six.Symbolic

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C6
open Malfatti Coding Coding.Tab6

open MelissenBridge.Model
private theorem one5 (T : Triangle) {g : Graph} {p : Plan} (h : planOK 6 g p = true) :
    (Book.single g).done (Solved 6 T (goal T 6)) := planned T (by decide) h
def planS1440 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1440 : planOK 6 g1440 planS1440 = true := by decide +kernel
def planS1441 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true,.aux 0 0 false]⟩
private theorem ok1441 : planOK 6 g1441 planS1441 = true := by decide +kernel
def planS1442 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1442 : planOK 6 g1442 planS1442 = true := by decide +kernel
def planS1443 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1443 : planOK 6 g1443 planS1443 = true := by decide +kernel
def planS1444 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1444 : planOK 6 g1444 planS1444 = true := by decide +kernel
def planS1445 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true,.aux 0 0 false]⟩
private theorem ok1445 : planOK 6 g1445 planS1445 = true := by decide +kernel
def planS1446 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1446 : planOK 6 g1446 planS1446 = true := by decide +kernel
def planS1447 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1447 : planOK 6 g1447 planS1447 = true := by decide +kernel
def planS1448 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 false,.aux 0 0 true]⟩
private theorem ok1448 : planOK 6 g1448 planS1448 = true := by decide +kernel
def planS1449 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1449 : planOK 6 g1449 planS1449 = true := by decide +kernel
def planS1450 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1450 : planOK 6 g1450 planS1450 = true := by decide +kernel
def planS1451 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1451 : planOK 6 g1451 planS1451 = true := by decide +kernel
def planS1452 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1452 : planOK 6 g1452 planS1452 = true := by decide +kernel
def planS1453 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1453 : planOK 6 g1453 planS1453 = true := by decide +kernel
def planS1454 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1454 : planOK 6 g1454 planS1454 = true := by decide +kernel
def planS1455 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1455 : planOK 6 g1455 planS1455 = true := by decide +kernel
theorem sym1440 (T : Triangle) : part1440.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1448 (Book.pair 1444 (Book.pair 1442 (Book.pair 1441 (one5 T ok1440) (one5 T ok1441)) (Book.pair 1443 (one5 T ok1442) (one5 T ok1443))) (Book.pair 1446 (Book.pair 1445 (one5 T ok1444) (one5 T ok1445)) (Book.pair 1447 (one5 T ok1446) (one5 T ok1447)))) (Book.pair 1452 (Book.pair 1450 (Book.pair 1449 (one5 T ok1448) (one5 T ok1449)) (Book.pair 1451 (one5 T ok1450) (one5 T ok1451))) (Book.pair 1454 (Book.pair 1453 (one5 T ok1452) (one5 T ok1453)) (Book.pair 1455 (one5 T ok1454) (one5 T ok1455)))))
def planS1456 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1456 : planOK 6 g1456 planS1456 = true := by decide +kernel
def planS1457 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1457 : planOK 6 g1457 planS1457 = true := by decide +kernel
def planS1458 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1458 : planOK 6 g1458 planS1458 = true := by decide +kernel
def planS1459 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1459 : planOK 6 g1459 planS1459 = true := by decide +kernel
def planS1460 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1460 : planOK 6 g1460 planS1460 = true := by decide +kernel
def planS1461 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1461 : planOK 6 g1461 planS1461 = true := by decide +kernel
def planS1462 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1462 : planOK 6 g1462 planS1462 = true := by decide +kernel
def planS1463 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1463 : planOK 6 g1463 planS1463 = true := by decide +kernel
def planS1464 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1464 : planOK 6 g1464 planS1464 = true := by decide +kernel
def planS1465 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1465 : planOK 6 g1465 planS1465 = true := by decide +kernel
def planS1466 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1466 : planOK 6 g1466 planS1466 = true := by decide +kernel
def planS1467 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false,.aux 0 0 false]⟩
private theorem ok1467 : planOK 6 g1467 planS1467 = true := by decide +kernel
def planS1468 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1468 : planOK 6 g1468 planS1468 = true := by decide +kernel
def planS1469 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1469 : planOK 6 g1469 planS1469 = true := by decide +kernel
def planS1470 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1470 : planOK 6 g1470 planS1470 = true := by decide +kernel
def planS1471 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1471 : planOK 6 g1471 planS1471 = true := by decide +kernel
theorem sym1456 (T : Triangle) : part1456.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1464 (Book.pair 1460 (Book.pair 1458 (Book.pair 1457 (one5 T ok1456) (one5 T ok1457)) (Book.pair 1459 (one5 T ok1458) (one5 T ok1459))) (Book.pair 1462 (Book.pair 1461 (one5 T ok1460) (one5 T ok1461)) (Book.pair 1463 (one5 T ok1462) (one5 T ok1463)))) (Book.pair 1468 (Book.pair 1466 (Book.pair 1465 (one5 T ok1464) (one5 T ok1465)) (Book.pair 1467 (one5 T ok1466) (one5 T ok1467))) (Book.pair 1470 (Book.pair 1469 (one5 T ok1468) (one5 T ok1469)) (Book.pair 1471 (one5 T ok1470) (one5 T ok1471)))))
def planS1472 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1472 : planOK 6 g1472 planS1472 = true := by decide +kernel
def planS1473 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1473 : planOK 6 g1473 planS1473 = true := by decide +kernel
def planS1474 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1474 : planOK 6 g1474 planS1474 = true := by decide +kernel
def planS1475 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1475 : planOK 6 g1475 planS1475 = true := by decide +kernel
def planS1476 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1476 : planOK 6 g1476 planS1476 = true := by decide +kernel
def planS1477 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1477 : planOK 6 g1477 planS1477 = true := by decide +kernel
def planS1478 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1478 : planOK 6 g1478 planS1478 = true := by decide +kernel
def planS1479 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1479 : planOK 6 g1479 planS1479 = true := by decide +kernel
def planS1480 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1480 : planOK 6 g1480 planS1480 = true := by decide +kernel
def planS1481 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1481 : planOK 6 g1481 planS1481 = true := by decide +kernel
def planS1482 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1482 : planOK 6 g1482 planS1482 = true := by decide +kernel
def planS1483 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1483 : planOK 6 g1483 planS1483 = true := by decide +kernel
def planS1484 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1484 : planOK 6 g1484 planS1484 = true := by decide +kernel
def planS1485 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1485 : planOK 6 g1485 planS1485 = true := by decide +kernel
def planS1486 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1486 : planOK 6 g1486 planS1486 = true := by decide +kernel
def planS1487 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1487 : planOK 6 g1487 planS1487 = true := by decide +kernel
theorem sym1472 (T : Triangle) : part1472.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1480 (Book.pair 1476 (Book.pair 1474 (Book.pair 1473 (one5 T ok1472) (one5 T ok1473)) (Book.pair 1475 (one5 T ok1474) (one5 T ok1475))) (Book.pair 1478 (Book.pair 1477 (one5 T ok1476) (one5 T ok1477)) (Book.pair 1479 (one5 T ok1478) (one5 T ok1479)))) (Book.pair 1484 (Book.pair 1482 (Book.pair 1481 (one5 T ok1480) (one5 T ok1481)) (Book.pair 1483 (one5 T ok1482) (one5 T ok1483))) (Book.pair 1486 (Book.pair 1485 (one5 T ok1484) (one5 T ok1485)) (Book.pair 1487 (one5 T ok1486) (one5 T ok1487)))))
def planS1488 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1488 : planOK 6 g1488 planS1488 = true := by decide +kernel
def planS1489 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1489 : planOK 6 g1489 planS1489 = true := by decide +kernel
def planS1490 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1490 : planOK 6 g1490 planS1490 = true := by decide +kernel
def planS1491 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1491 : planOK 6 g1491 planS1491 = true := by decide +kernel
def planS1492 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1492 : planOK 6 g1492 planS1492 = true := by decide +kernel
def planS1493 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1493 : planOK 6 g1493 planS1493 = true := by decide +kernel
def planS1494 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1494 : planOK 6 g1494 planS1494 = true := by decide +kernel
def planS1495 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1495 : planOK 6 g1495 planS1495 = true := by decide +kernel
def planS1496 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1496 : planOK 6 g1496 planS1496 = true := by decide +kernel
def planS1497 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1497 : planOK 6 g1497 planS1497 = true := by decide +kernel
def planS1498 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1498 : planOK 6 g1498 planS1498 = true := by decide +kernel
def planS1499 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1499 : planOK 6 g1499 planS1499 = true := by decide +kernel
def planS1500 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1500 : planOK 6 g1500 planS1500 = true := by decide +kernel
def planS1501 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1501 : planOK 6 g1501 planS1501 = true := by decide +kernel
def planS1502 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1502 : planOK 6 g1502 planS1502 = true := by decide +kernel
def planS1503 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1503 : planOK 6 g1503 planS1503 = true := by decide +kernel
theorem sym1488 (T : Triangle) : part1488.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1496 (Book.pair 1492 (Book.pair 1490 (Book.pair 1489 (one5 T ok1488) (one5 T ok1489)) (Book.pair 1491 (one5 T ok1490) (one5 T ok1491))) (Book.pair 1494 (Book.pair 1493 (one5 T ok1492) (one5 T ok1493)) (Book.pair 1495 (one5 T ok1494) (one5 T ok1495)))) (Book.pair 1500 (Book.pair 1498 (Book.pair 1497 (one5 T ok1496) (one5 T ok1497)) (Book.pair 1499 (one5 T ok1498) (one5 T ok1499))) (Book.pair 1502 (Book.pair 1501 (one5 T ok1500) (one5 T ok1501)) (Book.pair 1503 (one5 T ok1502) (one5 T ok1503)))))
def planS1504 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1504 : planOK 6 g1504 planS1504 = true := by decide +kernel
def planS1505 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1505 : planOK 6 g1505 planS1505 = true := by decide +kernel
def planS1506 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1506 : planOK 6 g1506 planS1506 = true := by decide +kernel
def planS1507 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1507 : planOK 6 g1507 planS1507 = true := by decide +kernel
def planS1508 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1508 : planOK 6 g1508 planS1508 = true := by decide +kernel
def planS1509 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1509 : planOK 6 g1509 planS1509 = true := by decide +kernel
def planS1510 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1510 : planOK 6 g1510 planS1510 = true := by decide +kernel
def planS1511 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1511 : planOK 6 g1511 planS1511 = true := by decide +kernel
def planS1512 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1512 : planOK 6 g1512 planS1512 = true := by decide +kernel
def planS1513 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1513 : planOK 6 g1513 planS1513 = true := by decide +kernel
def planS1514 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1514 : planOK 6 g1514 planS1514 = true := by decide +kernel
def planS1515 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1515 : planOK 6 g1515 planS1515 = true := by decide +kernel
def planS1516 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1516 : planOK 6 g1516 planS1516 = true := by decide +kernel
def planS1517 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1517 : planOK 6 g1517 planS1517 = true := by decide +kernel
def planS1518 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1518 : planOK 6 g1518 planS1518 = true := by decide +kernel
def planS1519 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1519 : planOK 6 g1519 planS1519 = true := by decide +kernel
theorem sym1504 (T : Triangle) : part1504.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1512 (Book.pair 1508 (Book.pair 1506 (Book.pair 1505 (one5 T ok1504) (one5 T ok1505)) (Book.pair 1507 (one5 T ok1506) (one5 T ok1507))) (Book.pair 1510 (Book.pair 1509 (one5 T ok1508) (one5 T ok1509)) (Book.pair 1511 (one5 T ok1510) (one5 T ok1511)))) (Book.pair 1516 (Book.pair 1514 (Book.pair 1513 (one5 T ok1512) (one5 T ok1513)) (Book.pair 1515 (one5 T ok1514) (one5 T ok1515))) (Book.pair 1518 (Book.pair 1517 (one5 T ok1516) (one5 T ok1517)) (Book.pair 1519 (one5 T ok1518) (one5 T ok1519)))))
def planS1520 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1520 : planOK 6 g1520 planS1520 = true := by decide +kernel
def planS1521 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1521 : planOK 6 g1521 planS1521 = true := by decide +kernel
def planS1522 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1522 : planOK 6 g1522 planS1522 = true := by decide +kernel
def planS1523 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1523 : planOK 6 g1523 planS1523 = true := by decide +kernel
def planS1524 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1524 : planOK 6 g1524 planS1524 = true := by decide +kernel
def planS1525 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1525 : planOK 6 g1525 planS1525 = true := by decide +kernel
def planS1526 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1526 : planOK 6 g1526 planS1526 = true := by decide +kernel
def planS1527 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1527 : planOK 6 g1527 planS1527 = true := by decide +kernel
def planS1528 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1528 : planOK 6 g1528 planS1528 = true := by decide +kernel
def planS1529 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1529 : planOK 6 g1529 planS1529 = true := by decide +kernel
def planS1530 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1530 : planOK 6 g1530 planS1530 = true := by decide +kernel
def planS1531 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1531 : planOK 6 g1531 planS1531 = true := by decide +kernel
def planS1532 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1532 : planOK 6 g1532 planS1532 = true := by decide +kernel
def planS1533 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1533 : planOK 6 g1533 planS1533 = true := by decide +kernel
def planS1534 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1534 : planOK 6 g1534 planS1534 = true := by decide +kernel
def planS1535 : Plan := ⟨1,0,0,[.root,.stem 0 0,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true,.aux 0 0 true]⟩
private theorem ok1535 : planOK 6 g1535 planS1535 = true := by decide +kernel
theorem sym1520 (T : Triangle) : part1520.done (Solved 6 T (goal T 6)) :=
  (Book.pair 1528 (Book.pair 1524 (Book.pair 1522 (Book.pair 1521 (one5 T ok1520) (one5 T ok1521)) (Book.pair 1523 (one5 T ok1522) (one5 T ok1523))) (Book.pair 1526 (Book.pair 1525 (one5 T ok1524) (one5 T ok1525)) (Book.pair 1527 (one5 T ok1526) (one5 T ok1527)))) (Book.pair 1532 (Book.pair 1530 (Book.pair 1529 (one5 T ok1528) (one5 T ok1529)) (Book.pair 1531 (one5 T ok1530) (one5 T ok1531))) (Book.pair 1534 (Book.pair 1533 (one5 T ok1532) (one5 T ok1533)) (Book.pair 1535 (one5 T ok1534) (one5 T ok1535)))))

end MelissenBridge.Graphs.C6
