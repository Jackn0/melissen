import T.Bills
import T.Tab7.Book

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace MelissenBridge.Graphs.C7
open Malfatti Coding Coding.Tab7
open MelissenBridge.Model MelissenBridge.Further
private def label1344 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 1 true,.aux 0 1 true]
private def right1344 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1344 : backed 7 g1344 label1344 right1344 = true := by decide +kernel
private def label1345 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 2 0 true]
private def right1345 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 2 0 false]
private theorem ok1345 : backed 7 g1345 label1345 right1345 = true := by decide +kernel
private def label1346 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 true]
private def right1346 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1346 : backed 7 g1346 label1346 right1346 = true := by decide +kernel
private def label1347 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 1 true,.aux 2 0 true]
private def right1347 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 2 0 false]
private theorem ok1347 : backed 7 g1347 label1347 right1347 = true := by decide +kernel
private def label1348 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 1 true,.aux 0 1 true]
private def right1348 : List Mark := [.root,.stem 2 0,.stem 0 1,.stem 0 0,.aux 2 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1348 : backed 7 g1348 label1348 right1348 = true := by decide +kernel
private def label1349 : List Mark := [.root,.stem 1 0,.stem 0 4,.stem 0 0,.stem 0 3,.stem 0 1,.stem 0 2]
private def right1349 : List Mark := [.root,.stem 1 0,.stem 0 4,.stem 0 0,.stem 0 3,.stem 0 1,.stem 0 2]
private theorem ok1349 : backed 7 g1349 label1349 right1349 = true := by decide +kernel
private def label1350 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 3 false]
private def right1350 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 0 true]
private theorem ok1350 : backed 7 g1350 label1350 right1350 = true := by decide +kernel
private def label1351 : List Mark := [.root,.stem 1 0,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false]
private def right1351 : List Mark := [.root,.stem 1 0,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true]
private theorem ok1351 : backed 7 g1351 label1351 right1351 = true := by decide +kernel
private def label1352 : List Mark := [.root,.stem 1 0,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false]
private def right1352 : List Mark := [.root,.stem 1 0,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true]
private theorem ok1352 : backed 7 g1352 label1352 right1352 = true := by decide +kernel
private def label1353 : List Mark := [.root,.stem 1 0,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right1353 : List Mark := [.root,.stem 1 0,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok1353 : backed 7 g1353 label1353 right1353 = true := by decide +kernel
private def label1354 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 1,.stem 0 2,.aux 0 2 false,.aux 0 2 false]
private def right1354 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 1,.stem 0 2,.aux 0 0 true,.aux 0 0 false]
private theorem ok1354 : backed 7 g1354 label1354 right1354 = true := by decide +kernel
private def label1355 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false,.aux 0 2 false]
private def right1355 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1355 : backed 7 g1355 label1355 right1355 = true := by decide +kernel
private def label1356 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 false,.aux 0 2 false]
private def right1356 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1356 : backed 7 g1356 label1356 right1356 = true := by decide +kernel
private def label1357 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 2 false,.aux 0 1 false]
private def right1357 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1357 : backed 7 g1357 label1357 right1357 = true := by decide +kernel
private def label1358 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false]
private def right1358 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1358 : backed 7 g1358 label1358 right1358 = true := by decide +kernel
private def label1359 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1359 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1359 : backed 7 g1359 label1359 right1359 = true := by decide +kernel
theorem sym1344 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1344.done (Solved 7 T B) :=
  (Book.pair 1352 (Book.pair 1348 (Book.pair 1346 (Book.pair 1345 (by_marks (by decide) h ok1344) (by_marks (by decide) h ok1345)) (Book.pair 1347 (by_marks (by decide) h ok1346) (by_marks (by decide) h ok1347))) (Book.pair 1350 (Book.pair 1349 (by_marks (by decide) h ok1348) (by_marks (by decide) h ok1349)) (Book.pair 1351 (by_marks (by decide) h ok1350) (by_marks (by decide) h ok1351)))) (Book.pair 1356 (Book.pair 1354 (Book.pair 1353 (by_marks (by decide) h ok1352) (by_marks (by decide) h ok1353)) (Book.pair 1355 (by_marks (by decide) h ok1354) (by_marks (by decide) h ok1355))) (Book.pair 1358 (Book.pair 1357 (by_marks (by decide) h ok1356) (by_marks (by decide) h ok1357)) (Book.pair 1359 (by_marks (by decide) h ok1358) (by_marks (by decide) h ok1359)))))
private def label1360 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 false]
private def right1360 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1360 : backed 7 g1360 label1360 right1360 = true := by decide +kernel
private def label1361 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1361 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1361 : backed 7 g1361 label1361 right1361 = true := by decide +kernel
private def label1362 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false]
private def right1362 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1362 : backed 7 g1362 label1362 right1362 = true := by decide +kernel
private def label1363 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 3 true]
private def right1363 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 0 true]
private theorem ok1363 : backed 7 g1363 label1363 right1363 = true := by decide +kernel
private def label1364 : List Mark := [.root,.stem 1 0,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 1 0 false]
private def right1364 : List Mark := [.root,.stem 1 0,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 1 0 true]
private theorem ok1364 : backed 7 g1364 label1364 right1364 = true := by decide +kernel
private def label1365 : List Mark := [.root,.stem 1 0,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 true]
private def right1365 : List Mark := [.root,.stem 1 0,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true]
private theorem ok1365 : backed 7 g1365 label1365 right1365 = true := by decide +kernel
private def label1366 : List Mark := [.root,.stem 1 0,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 true]
private def right1366 : List Mark := [.root,.stem 1 0,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true]
private theorem ok1366 : backed 7 g1366 label1366 right1366 = true := by decide +kernel
private def label1367 : List Mark := [.root,.stem 1 0,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right1367 : List Mark := [.root,.stem 1 0,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok1367 : backed 7 g1367 label1367 right1367 = true := by decide +kernel
private def label1368 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false,.aux 1 0 false]
private def right1368 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 1 0 true]
private theorem ok1368 : backed 7 g1368 label1368 right1368 = true := by decide +kernel
private def label1369 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false,.aux 0 2 true]
private def right1369 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1369 : backed 7 g1369 label1369 right1369 = true := by decide +kernel
private def label1370 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 false,.aux 0 2 true]
private def right1370 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1370 : backed 7 g1370 label1370 right1370 = true := by decide +kernel
private def label1371 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 1 0 false]
private def right1371 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 1 0 true]
private theorem ok1371 : backed 7 g1371 label1371 right1371 = true := by decide +kernel
private def label1372 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 2 false,.aux 0 0 true]
private def right1372 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1372 : backed 7 g1372 label1372 right1372 = true := by decide +kernel
private def label1373 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 2 false,.aux 0 1 true]
private def right1373 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1373 : backed 7 g1373 label1373 right1373 = true := by decide +kernel
private def label1374 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 2 true]
private def right1374 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1374 : backed 7 g1374 label1374 right1374 = true := by decide +kernel
private def label1375 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 true]
private def right1375 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1375 : backed 7 g1375 label1375 right1375 = true := by decide +kernel
theorem sym1360 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1360.done (Solved 7 T B) :=
  (Book.pair 1368 (Book.pair 1364 (Book.pair 1362 (Book.pair 1361 (by_marks (by decide) h ok1360) (by_marks (by decide) h ok1361)) (Book.pair 1363 (by_marks (by decide) h ok1362) (by_marks (by decide) h ok1363))) (Book.pair 1366 (Book.pair 1365 (by_marks (by decide) h ok1364) (by_marks (by decide) h ok1365)) (Book.pair 1367 (by_marks (by decide) h ok1366) (by_marks (by decide) h ok1367)))) (Book.pair 1372 (Book.pair 1370 (Book.pair 1369 (by_marks (by decide) h ok1368) (by_marks (by decide) h ok1369)) (Book.pair 1371 (by_marks (by decide) h ok1370) (by_marks (by decide) h ok1371))) (Book.pair 1374 (Book.pair 1373 (by_marks (by decide) h ok1372) (by_marks (by decide) h ok1373)) (Book.pair 1375 (by_marks (by decide) h ok1374) (by_marks (by decide) h ok1375)))))
private def label1376 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 1 0 false]
private def right1376 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true]
private theorem ok1376 : backed 7 g1376 label1376 right1376 = true := by decide +kernel
private def label1377 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 true]
private def right1377 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1377 : backed 7 g1377 label1377 right1377 = true := by decide +kernel
private def label1378 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 true]
private def right1378 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1378 : backed 7 g1378 label1378 right1378 = true := by decide +kernel
private def label1379 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 0 true]
private def right1379 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1379 : backed 7 g1379 label1379 right1379 = true := by decide +kernel
private def label1380 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false,.aux 0 2 false]
private def right1380 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1380 : backed 7 g1380 label1380 right1380 = true := by decide +kernel
private def label1381 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false]
private def right1381 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1381 : backed 7 g1381 label1381 right1381 = true := by decide +kernel
private def label1382 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1382 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1382 : backed 7 g1382 label1382 right1382 = true := by decide +kernel
private def label1383 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false,.aux 1 0 false]
private def right1383 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false,.aux 1 0 true]
private theorem ok1383 : backed 7 g1383 label1383 right1383 = true := by decide +kernel
private def label1384 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 1 0 false]
private def right1384 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false,.aux 1 0 true]
private theorem ok1384 : backed 7 g1384 label1384 right1384 = true := by decide +kernel
private def label1385 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 false,.aux 1 0 false]
private def right1385 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false,.aux 1 0 true]
private theorem ok1385 : backed 7 g1385 label1385 right1385 = true := by decide +kernel
private def label1386 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false,.aux 1 0 false]
private def right1386 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false,.aux 1 0 true]
private theorem ok1386 : backed 7 g1386 label1386 right1386 = true := by decide +kernel
private def label1387 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false,.aux 1 0 false]
private def right1387 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false,.aux 1 0 true]
private theorem ok1387 : backed 7 g1387 label1387 right1387 = true := by decide +kernel
private def label1388 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 1 0 false,.aux 0 2 true]
private def right1388 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 1 0 true,.aux 0 0 true]
private theorem ok1388 : backed 7 g1388 label1388 right1388 = true := by decide +kernel
private def label1389 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 1,.stem 0 2,.aux 0 2 true,.aux 0 2 true]
private def right1389 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 1,.stem 0 2,.aux 0 0 true,.aux 0 0 false]
private theorem ok1389 : backed 7 g1389 label1389 right1389 = true := by decide +kernel
private def label1390 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 true,.aux 0 2 true]
private def right1390 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1390 : backed 7 g1390 label1390 right1390 = true := by decide +kernel
private def label1391 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 1 0 false,.aux 1 0 false]
private def right1391 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok1391 : backed 7 g1391 label1391 right1391 = true := by decide +kernel
theorem sym1376 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1376.done (Solved 7 T B) :=
  (Book.pair 1384 (Book.pair 1380 (Book.pair 1378 (Book.pair 1377 (by_marks (by decide) h ok1376) (by_marks (by decide) h ok1377)) (Book.pair 1379 (by_marks (by decide) h ok1378) (by_marks (by decide) h ok1379))) (Book.pair 1382 (Book.pair 1381 (by_marks (by decide) h ok1380) (by_marks (by decide) h ok1381)) (Book.pair 1383 (by_marks (by decide) h ok1382) (by_marks (by decide) h ok1383)))) (Book.pair 1388 (Book.pair 1386 (Book.pair 1385 (by_marks (by decide) h ok1384) (by_marks (by decide) h ok1385)) (Book.pair 1387 (by_marks (by decide) h ok1386) (by_marks (by decide) h ok1387))) (Book.pair 1390 (Book.pair 1389 (by_marks (by decide) h ok1388) (by_marks (by decide) h ok1389)) (Book.pair 1391 (by_marks (by decide) h ok1390) (by_marks (by decide) h ok1391)))))
private def label1392 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 1 0 false,.aux 0 1 true]
private def right1392 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 1 0 true,.aux 0 0 true]
private theorem ok1392 : backed 7 g1392 label1392 right1392 = true := by decide +kernel
private def label1393 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 2 true]
private def right1393 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1393 : backed 7 g1393 label1393 right1393 = true := by decide +kernel
private def label1394 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 1 0 false,.aux 1 0 false]
private def right1394 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok1394 : backed 7 g1394 label1394 right1394 = true := by decide +kernel
private def label1395 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 2 true,.aux 0 1 true]
private def right1395 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1395 : backed 7 g1395 label1395 right1395 = true := by decide +kernel
private def label1396 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true]
private def right1396 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1396 : backed 7 g1396 label1396 right1396 = true := by decide +kernel
private def label1397 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 0 0 true]
private def right1397 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 0 0 true]
private theorem ok1397 : backed 7 g1397 label1397 right1397 = true := by decide +kernel
private def label1398 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1398 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1398 : backed 7 g1398 label1398 right1398 = true := by decide +kernel
private def label1399 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 1 true]
private def right1399 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1399 : backed 7 g1399 label1399 right1399 = true := by decide +kernel
private def label1400 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1400 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1400 : backed 7 g1400 label1400 right1400 = true := by decide +kernel
private def label1401 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true]
private def right1401 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1401 : backed 7 g1401 label1401 right1401 = true := by decide +kernel
private def label1402 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 true,.aux 0 2 true]
private def right1402 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1402 : backed 7 g1402 label1402 right1402 = true := by decide +kernel
private def label1403 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 1 0 false,.aux 1 0 false]
private def right1403 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 1 0 true,.aux 1 0 false]
private theorem ok1403 : backed 7 g1403 label1403 right1403 = true := by decide +kernel
private def label1404 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true]
private def right1404 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1404 : backed 7 g1404 label1404 right1404 = true := by decide +kernel
private def label1405 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1405 : List Mark := [.root,.stem 1 0,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1405 : backed 7 g1405 label1405 right1405 = true := by decide +kernel
private def label1406 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 0 0 true]
private def right1406 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 0 0 false]
private theorem ok1406 : backed 7 g1406 label1406 right1406 = true := by decide +kernel
private def label1407 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 1 0 false]
private def right1407 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1407 : backed 7 g1407 label1407 right1407 = true := by decide +kernel
theorem sym1392 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1392.done (Solved 7 T B) :=
  (Book.pair 1400 (Book.pair 1396 (Book.pair 1394 (Book.pair 1393 (by_marks (by decide) h ok1392) (by_marks (by decide) h ok1393)) (Book.pair 1395 (by_marks (by decide) h ok1394) (by_marks (by decide) h ok1395))) (Book.pair 1398 (Book.pair 1397 (by_marks (by decide) h ok1396) (by_marks (by decide) h ok1397)) (Book.pair 1399 (by_marks (by decide) h ok1398) (by_marks (by decide) h ok1399)))) (Book.pair 1404 (Book.pair 1402 (Book.pair 1401 (by_marks (by decide) h ok1400) (by_marks (by decide) h ok1401)) (Book.pair 1403 (by_marks (by decide) h ok1402) (by_marks (by decide) h ok1403))) (Book.pair 1406 (Book.pair 1405 (by_marks (by decide) h ok1404) (by_marks (by decide) h ok1405)) (Book.pair 1407 (by_marks (by decide) h ok1406) (by_marks (by decide) h ok1407)))))
private def label1408 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 0 1 true]
private def right1408 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 0 0 false]
private theorem ok1408 : backed 7 g1408 label1408 right1408 = true := by decide +kernel
private def label1409 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 1 0 false]
private def right1409 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1409 : backed 7 g1409 label1409 right1409 = true := by decide +kernel
private def label1410 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 1 0 false,.aux 0 0 true]
private def right1410 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 0 0 false]
private theorem ok1410 : backed 7 g1410 label1410 right1410 = true := by decide +kernel
private def label1411 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 1 0 false,.aux 1 0 false]
private def right1411 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1411 : backed 7 g1411 label1411 right1411 = true := by decide +kernel
private def label1412 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 1 0 false,.aux 0 1 true]
private def right1412 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 0 0 false]
private theorem ok1412 : backed 7 g1412 label1412 right1412 = true := by decide +kernel
private def label1413 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 1 0 false,.aux 1 0 false]
private def right1413 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1413 : backed 7 g1413 label1413 right1413 = true := by decide +kernel
private def label1414 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 1 0 false]
private def right1414 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1414 : backed 7 g1414 label1414 right1414 = true := by decide +kernel
private def label1415 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 1 0 false,.aux 0 0 false]
private def right1415 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 0 0 false]
private theorem ok1415 : backed 7 g1415 label1415 right1415 = true := by decide +kernel
private def label1416 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 1 0 false,.aux 1 0 false]
private def right1416 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1416 : backed 7 g1416 label1416 right1416 = true := by decide +kernel
private def label1417 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 1 0 false,.aux 0 1 false]
private def right1417 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 0 0 false]
private theorem ok1417 : backed 7 g1417 label1417 right1417 = true := by decide +kernel
private def label1418 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 1,.aux 1 0 false,.aux 0 1 true,.aux 0 1 true]
private def right1418 : List Mark := [.root,.stem 1 0,.stem 0 0,.stem 0 1,.aux 1 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1418 : backed 7 g1418 label1418 right1418 = true := by decide +kernel
private def label1419 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 0 0 true,.aux 0 0 true]
private def right1419 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1419 : backed 7 g1419 label1419 right1419 = true := by decide +kernel
private def label1420 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 false,.aux 1 0 false]
private def right1420 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1420 : backed 7 g1420 label1420 right1420 = true := by decide +kernel
private def label1421 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 0 0 true,.aux 0 1 true]
private def right1421 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1421 : backed 7 g1421 label1421 right1421 = true := by decide +kernel
private def label1422 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 0 0 true,.aux 0 0 true]
private def right1422 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1422 : backed 7 g1422 label1422 right1422 = true := by decide +kernel
private def label1423 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 false,.aux 1 0 false]
private def right1423 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1423 : backed 7 g1423 label1423 right1423 = true := by decide +kernel
theorem sym1408 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1408.done (Solved 7 T B) :=
  (Book.pair 1416 (Book.pair 1412 (Book.pair 1410 (Book.pair 1409 (by_marks (by decide) h ok1408) (by_marks (by decide) h ok1409)) (Book.pair 1411 (by_marks (by decide) h ok1410) (by_marks (by decide) h ok1411))) (Book.pair 1414 (Book.pair 1413 (by_marks (by decide) h ok1412) (by_marks (by decide) h ok1413)) (Book.pair 1415 (by_marks (by decide) h ok1414) (by_marks (by decide) h ok1415)))) (Book.pair 1420 (Book.pair 1418 (Book.pair 1417 (by_marks (by decide) h ok1416) (by_marks (by decide) h ok1417)) (Book.pair 1419 (by_marks (by decide) h ok1418) (by_marks (by decide) h ok1419))) (Book.pair 1422 (Book.pair 1421 (by_marks (by decide) h ok1420) (by_marks (by decide) h ok1421)) (Book.pair 1423 (by_marks (by decide) h ok1422) (by_marks (by decide) h ok1423)))))
private def label1424 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 0 1 true,.aux 1 0 false]
private def right1424 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 0 0 true,.aux 1 0 false]
private theorem ok1424 : backed 7 g1424 label1424 right1424 = true := by decide +kernel
private def label1425 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 0 1 true,.aux 0 1 true]
private def right1425 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1425 : backed 7 g1425 label1425 right1425 = true := by decide +kernel
private def label1426 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 0 1 true,.aux 1 0 false]
private def right1426 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 0 0 true,.aux 1 0 false]
private theorem ok1426 : backed 7 g1426 label1426 right1426 = true := by decide +kernel
private def label1427 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 0 0 true,.aux 0 0 true]
private def right1427 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1427 : backed 7 g1427 label1427 right1427 = true := by decide +kernel
private def label1428 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 false,.aux 1 0 false]
private def right1428 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1428 : backed 7 g1428 label1428 right1428 = true := by decide +kernel
private def label1429 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 false,.aux 0 1 true,.aux 0 1 true]
private def right1429 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 1 0 true,.aux 0 0 true,.aux 0 0 false]
private theorem ok1429 : backed 7 g1429 label1429 right1429 = true := by decide +kernel
private def label1430 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 1 0 false,.aux 1 0 false]
private def right1430 : List Mark := [.root,.stem 1 0,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 1 0 true,.aux 1 0 false]
private theorem ok1430 : backed 7 g1430 label1430 right1430 = true := by decide +kernel
private def label1431 : List Mark := [.root,.stem 0 5,.stem 0 0,.stem 0 4,.stem 0 1,.stem 0 3,.stem 0 2]
private def right1431 : List Mark := [.root,.stem 0 5,.stem 0 0,.stem 0 4,.stem 0 1,.stem 0 3,.stem 0 2]
private theorem ok1431 : backed 7 g1431 label1431 right1431 = true := by decide +kernel
private def label1432 : List Mark := [.root,.stem 0 0,.stem 0 1,.stem 0 2,.stem 0 4,.stem 0 3,.aux 0 4 false]
private def right1432 : List Mark := [.root,.stem 0 0,.stem 0 1,.stem 0 2,.stem 0 4,.stem 0 3,.aux 0 0 true]
private theorem ok1432 : backed 7 g1432 label1432 right1432 = true := by decide +kernel
private def label1433 : List Mark := [.root,.stem 0 4,.stem 0 0,.stem 0 3,.stem 0 1,.stem 0 2,.aux 0 2 false]
private def right1433 : List Mark := [.root,.stem 0 4,.stem 0 0,.stem 0 3,.stem 0 1,.stem 0 2,.aux 0 0 true]
private theorem ok1433 : backed 7 g1433 label1433 right1433 = true := by decide +kernel
private def label1434 : List Mark := [.root,.stem 0 4,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 3 false]
private def right1434 : List Mark := [.root,.stem 0 4,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 0 true]
private theorem ok1434 : backed 7 g1434 label1434 right1434 = true := by decide +kernel
private def label1435 : List Mark := [.root,.stem 0 4,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false]
private def right1435 : List Mark := [.root,.stem 0 4,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true]
private theorem ok1435 : backed 7 g1435 label1435 right1435 = true := by decide +kernel
private def label1436 : List Mark := [.root,.stem 0 4,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false]
private def right1436 : List Mark := [.root,.stem 0 4,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok1436 : backed 7 g1436 label1436 right1436 = true := by decide +kernel
private def label1437 : List Mark := [.root,.stem 0 0,.stem 0 1,.stem 0 2,.stem 0 3,.aux 0 3 false,.aux 0 3 false]
private def right1437 : List Mark := [.root,.stem 0 0,.stem 0 1,.stem 0 2,.stem 0 3,.aux 0 0 true,.aux 0 0 false]
private theorem ok1437 : backed 7 g1437 label1437 right1437 = true := by decide +kernel
private def label1438 : List Mark := [.root,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 3 false,.aux 0 3 false]
private def right1438 : List Mark := [.root,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 0 true,.aux 0 0 false]
private theorem ok1438 : backed 7 g1438 label1438 right1438 = true := by decide +kernel
private def label1439 : List Mark := [.root,.stem 0 0,.stem 0 3,.stem 0 1,.stem 0 2,.aux 0 3 false,.aux 0 2 false]
private def right1439 : List Mark := [.root,.stem 0 0,.stem 0 3,.stem 0 1,.stem 0 2,.aux 0 0 true,.aux 0 0 false]
private theorem ok1439 : backed 7 g1439 label1439 right1439 = true := by decide +kernel
theorem sym1424 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1424.done (Solved 7 T B) :=
  (Book.pair 1432 (Book.pair 1428 (Book.pair 1426 (Book.pair 1425 (by_marks (by decide) h ok1424) (by_marks (by decide) h ok1425)) (Book.pair 1427 (by_marks (by decide) h ok1426) (by_marks (by decide) h ok1427))) (Book.pair 1430 (Book.pair 1429 (by_marks (by decide) h ok1428) (by_marks (by decide) h ok1429)) (Book.pair 1431 (by_marks (by decide) h ok1430) (by_marks (by decide) h ok1431)))) (Book.pair 1436 (Book.pair 1434 (Book.pair 1433 (by_marks (by decide) h ok1432) (by_marks (by decide) h ok1433)) (Book.pair 1435 (by_marks (by decide) h ok1434) (by_marks (by decide) h ok1435))) (Book.pair 1438 (Book.pair 1437 (by_marks (by decide) h ok1436) (by_marks (by decide) h ok1437)) (Book.pair 1439 (by_marks (by decide) h ok1438) (by_marks (by decide) h ok1439)))))
private def label1440 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 false,.aux 0 2 false]
private def right1440 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1440 : backed 7 g1440 label1440 right1440 = true := by decide +kernel
private def label1441 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 3 false,.aux 0 1 false]
private def right1441 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1441 : backed 7 g1441 label1441 right1441 = true := by decide +kernel
private def label1442 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 1 false,.aux 0 2 false]
private def right1442 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1442 : backed 7 g1442 label1442 right1442 = true := by decide +kernel
private def label1443 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false,.aux 0 2 false]
private def right1443 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1443 : backed 7 g1443 label1443 right1443 = true := by decide +kernel
private def label1444 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 1,.stem 0 2,.aux 0 2 false,.aux 0 2 false]
private def right1444 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 1,.stem 0 2,.aux 0 0 true,.aux 0 0 false]
private theorem ok1444 : backed 7 g1444 label1444 right1444 = true := by decide +kernel
private def label1445 : List Mark := [.root,.stem 0 1,.stem 0 3,.stem 0 0,.stem 0 2,.aux 0 0 false,.aux 0 3 false]
private def right1445 : List Mark := [.root,.stem 0 1,.stem 0 3,.stem 0 0,.stem 0 2,.aux 0 0 true,.aux 0 0 false]
private theorem ok1445 : backed 7 g1445 label1445 right1445 = true := by decide +kernel
private def label1446 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false]
private def right1446 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1446 : backed 7 g1446 label1446 right1446 = true := by decide +kernel
private def label1447 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1447 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1447 : backed 7 g1447 label1447 right1447 = true := by decide +kernel
private def label1448 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 false]
private def right1448 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1448 : backed 7 g1448 label1448 right1448 = true := by decide +kernel
private def label1449 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1449 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1449 : backed 7 g1449 label1449 right1449 = true := by decide +kernel
private def label1450 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 1 false]
private def right1450 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1450 : backed 7 g1450 label1450 right1450 = true := by decide +kernel
private def label1451 : List Mark := [.root,.stem 0 0,.stem 0 1,.stem 0 2,.stem 0 4,.stem 0 3,.aux 0 4 true]
private def right1451 : List Mark := [.root,.stem 0 0,.stem 0 1,.stem 0 2,.stem 0 4,.stem 0 3,.aux 0 0 true]
private theorem ok1451 : backed 7 g1451 label1451 right1451 = true := by decide +kernel
private def label1452 : List Mark := [.root,.stem 0 4,.stem 0 0,.stem 0 3,.stem 0 1,.stem 0 2,.aux 0 2 true]
private def right1452 : List Mark := [.root,.stem 0 4,.stem 0 0,.stem 0 3,.stem 0 1,.stem 0 2,.aux 0 0 true]
private theorem ok1452 : backed 7 g1452 label1452 right1452 = true := by decide +kernel
private def label1453 : List Mark := [.root,.stem 0 4,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 3 true]
private def right1453 : List Mark := [.root,.stem 0 4,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 0 true]
private theorem ok1453 : backed 7 g1453 label1453 right1453 = true := by decide +kernel
private def label1454 : List Mark := [.root,.stem 0 4,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 true]
private def right1454 : List Mark := [.root,.stem 0 4,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true]
private theorem ok1454 : backed 7 g1454 label1454 right1454 = true := by decide +kernel
private def label1455 : List Mark := [.root,.stem 0 4,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private def right1455 : List Mark := [.root,.stem 0 4,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true]
private theorem ok1455 : backed 7 g1455 label1455 right1455 = true := by decide +kernel
theorem sym1440 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1440.done (Solved 7 T B) :=
  (Book.pair 1448 (Book.pair 1444 (Book.pair 1442 (Book.pair 1441 (by_marks (by decide) h ok1440) (by_marks (by decide) h ok1441)) (Book.pair 1443 (by_marks (by decide) h ok1442) (by_marks (by decide) h ok1443))) (Book.pair 1446 (Book.pair 1445 (by_marks (by decide) h ok1444) (by_marks (by decide) h ok1445)) (Book.pair 1447 (by_marks (by decide) h ok1446) (by_marks (by decide) h ok1447)))) (Book.pair 1452 (Book.pair 1450 (Book.pair 1449 (by_marks (by decide) h ok1448) (by_marks (by decide) h ok1449)) (Book.pair 1451 (by_marks (by decide) h ok1450) (by_marks (by decide) h ok1451))) (Book.pair 1454 (Book.pair 1453 (by_marks (by decide) h ok1452) (by_marks (by decide) h ok1453)) (Book.pair 1455 (by_marks (by decide) h ok1454) (by_marks (by decide) h ok1455)))))
private def label1456 : List Mark := [.root,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 3 false,.aux 0 3 true]
private def right1456 : List Mark := [.root,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 0 true,.aux 0 0 false]
private theorem ok1456 : backed 7 g1456 label1456 right1456 = true := by decide +kernel
private def label1457 : List Mark := [.root,.stem 0 0,.stem 0 3,.stem 0 1,.stem 0 2,.aux 0 3 false,.aux 0 2 true]
private def right1457 : List Mark := [.root,.stem 0 0,.stem 0 3,.stem 0 1,.stem 0 2,.aux 0 0 true,.aux 0 0 false]
private theorem ok1457 : backed 7 g1457 label1457 right1457 = true := by decide +kernel
private def label1458 : List Mark := [.root,.stem 0 0,.stem 0 3,.stem 0 1,.stem 0 2,.aux 0 2 false,.aux 0 3 true]
private def right1458 : List Mark := [.root,.stem 0 0,.stem 0 3,.stem 0 1,.stem 0 2,.aux 0 0 true,.aux 0 0 false]
private theorem ok1458 : backed 7 g1458 label1458 right1458 = true := by decide +kernel
private def label1459 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 false,.aux 0 2 true]
private def right1459 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1459 : backed 7 g1459 label1459 right1459 = true := by decide +kernel
private def label1460 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false,.aux 0 0 true]
private def right1460 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1460 : backed 7 g1460 label1460 right1460 = true := by decide +kernel
private def label1461 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 3 false,.aux 0 1 true]
private def right1461 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1461 : backed 7 g1461 label1461 right1461 = true := by decide +kernel
private def label1462 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 1 false,.aux 0 3 true]
private def right1462 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1462 : backed 7 g1462 label1462 right1462 = true := by decide +kernel
private def label1463 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 1 false,.aux 0 2 true]
private def right1463 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1463 : backed 7 g1463 label1463 right1463 = true := by decide +kernel
private def label1464 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false,.aux 0 1 true]
private def right1464 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1464 : backed 7 g1464 label1464 right1464 = true := by decide +kernel
private def label1465 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false,.aux 0 2 true]
private def right1465 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1465 : backed 7 g1465 label1465 right1465 = true := by decide +kernel
private def label1466 : List Mark := [.root,.stem 0 1,.stem 0 3,.stem 0 0,.stem 0 2,.aux 0 0 false,.aux 0 3 true]
private def right1466 : List Mark := [.root,.stem 0 1,.stem 0 3,.stem 0 0,.stem 0 2,.aux 0 0 true,.aux 0 0 false]
private theorem ok1466 : backed 7 g1466 label1466 right1466 = true := by decide +kernel
private def label1467 : List Mark := [.root,.stem 0 1,.stem 0 3,.stem 0 0,.stem 0 2,.aux 0 3 false,.aux 0 0 true]
private def right1467 : List Mark := [.root,.stem 0 1,.stem 0 3,.stem 0 0,.stem 0 2,.aux 0 0 true,.aux 0 0 false]
private theorem ok1467 : backed 7 g1467 label1467 right1467 = true := by decide +kernel
private def label1468 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 true]
private def right1468 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1468 : backed 7 g1468 label1468 right1468 = true := by decide +kernel
private def label1469 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 true]
private def right1469 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1469 : backed 7 g1469 label1469 right1469 = true := by decide +kernel
private def label1470 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 1 true]
private def right1470 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1470 : backed 7 g1470 label1470 right1470 = true := by decide +kernel
private def label1471 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 1 false,.aux 0 0 true]
private def right1471 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1471 : backed 7 g1471 label1471 right1471 = true := by decide +kernel
theorem sym1456 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1456.done (Solved 7 T B) :=
  (Book.pair 1464 (Book.pair 1460 (Book.pair 1458 (Book.pair 1457 (by_marks (by decide) h ok1456) (by_marks (by decide) h ok1457)) (Book.pair 1459 (by_marks (by decide) h ok1458) (by_marks (by decide) h ok1459))) (Book.pair 1462 (Book.pair 1461 (by_marks (by decide) h ok1460) (by_marks (by decide) h ok1461)) (Book.pair 1463 (by_marks (by decide) h ok1462) (by_marks (by decide) h ok1463)))) (Book.pair 1468 (Book.pair 1466 (Book.pair 1465 (by_marks (by decide) h ok1464) (by_marks (by decide) h ok1465)) (Book.pair 1467 (by_marks (by decide) h ok1466) (by_marks (by decide) h ok1467))) (Book.pair 1470 (Book.pair 1469 (by_marks (by decide) h ok1468) (by_marks (by decide) h ok1469)) (Book.pair 1471 (by_marks (by decide) h ok1470) (by_marks (by decide) h ok1471)))))
private def label1472 : List Mark := [.root,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 3 false,.aux 0 3 false]
private def right1472 : List Mark := [.root,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 0 true,.aux 0 0 false]
private theorem ok1472 : backed 7 g1472 label1472 right1472 = true := by decide +kernel
private def label1473 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 false,.aux 0 2 false]
private def right1473 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1473 : backed 7 g1473 label1473 right1473 = true := by decide +kernel
private def label1474 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 false,.aux 0 1 false]
private def right1474 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1474 : backed 7 g1474 label1474 right1474 = true := by decide +kernel
private def label1475 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 false,.aux 0 0 false]
private def right1475 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1475 : backed 7 g1475 label1475 right1475 = true := by decide +kernel
private def label1476 : List Mark := [.root,.stem 0 0,.stem 0 1,.stem 0 2,.stem 0 3,.aux 0 3 true,.aux 0 3 true]
private def right1476 : List Mark := [.root,.stem 0 0,.stem 0 1,.stem 0 2,.stem 0 3,.aux 0 0 true,.aux 0 0 false]
private theorem ok1476 : backed 7 g1476 label1476 right1476 = true := by decide +kernel
private def label1477 : List Mark := [.root,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 3 true,.aux 0 3 true]
private def right1477 : List Mark := [.root,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 0 true,.aux 0 0 false]
private theorem ok1477 : backed 7 g1477 label1477 right1477 = true := by decide +kernel
private def label1478 : List Mark := [.root,.stem 0 0,.stem 0 3,.stem 0 1,.stem 0 2,.aux 0 3 true,.aux 0 2 true]
private def right1478 : List Mark := [.root,.stem 0 0,.stem 0 3,.stem 0 1,.stem 0 2,.aux 0 0 true,.aux 0 0 false]
private theorem ok1478 : backed 7 g1478 label1478 right1478 = true := by decide +kernel
private def label1479 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 2 true]
private def right1479 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1479 : backed 7 g1479 label1479 right1479 = true := by decide +kernel
private def label1480 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 3 true,.aux 0 1 true]
private def right1480 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1480 : backed 7 g1480 label1480 right1480 = true := by decide +kernel
private def label1481 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 1 true,.aux 0 2 true]
private def right1481 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1481 : backed 7 g1481 label1481 right1481 = true := by decide +kernel
private def label1482 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 true,.aux 0 2 true]
private def right1482 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1482 : backed 7 g1482 label1482 right1482 = true := by decide +kernel
private def label1483 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 1,.stem 0 2,.aux 0 2 true,.aux 0 2 true]
private def right1483 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 1,.stem 0 2,.aux 0 0 true,.aux 0 0 false]
private theorem ok1483 : backed 7 g1483 label1483 right1483 = true := by decide +kernel
private def label1484 : List Mark := [.root,.stem 0 1,.stem 0 3,.stem 0 0,.stem 0 2,.aux 0 0 true,.aux 0 3 true]
private def right1484 : List Mark := [.root,.stem 0 1,.stem 0 3,.stem 0 0,.stem 0 2,.aux 0 0 true,.aux 0 0 false]
private theorem ok1484 : backed 7 g1484 label1484 right1484 = true := by decide +kernel
private def label1485 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true]
private def right1485 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1485 : backed 7 g1485 label1485 right1485 = true := by decide +kernel
private def label1486 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1486 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1486 : backed 7 g1486 label1486 right1486 = true := by decide +kernel
private def label1487 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 1 true]
private def right1487 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1487 : backed 7 g1487 label1487 right1487 = true := by decide +kernel
theorem sym1472 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1472.done (Solved 7 T B) :=
  (Book.pair 1480 (Book.pair 1476 (Book.pair 1474 (Book.pair 1473 (by_marks (by decide) h ok1472) (by_marks (by decide) h ok1473)) (Book.pair 1475 (by_marks (by decide) h ok1474) (by_marks (by decide) h ok1475))) (Book.pair 1478 (Book.pair 1477 (by_marks (by decide) h ok1476) (by_marks (by decide) h ok1477)) (Book.pair 1479 (by_marks (by decide) h ok1478) (by_marks (by decide) h ok1479)))) (Book.pair 1484 (Book.pair 1482 (Book.pair 1481 (by_marks (by decide) h ok1480) (by_marks (by decide) h ok1481)) (Book.pair 1483 (by_marks (by decide) h ok1482) (by_marks (by decide) h ok1483))) (Book.pair 1486 (Book.pair 1485 (by_marks (by decide) h ok1484) (by_marks (by decide) h ok1485)) (Book.pair 1487 (by_marks (by decide) h ok1486) (by_marks (by decide) h ok1487)))))
private def label1488 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1488 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1488 : backed 7 g1488 label1488 right1488 = true := by decide +kernel
private def label1489 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 1 true,.aux 0 1 true]
private def right1489 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1489 : backed 7 g1489 label1489 right1489 = true := by decide +kernel
private def label1490 : List Mark := [.root,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 3 true,.aux 0 3 true]
private def right1490 : List Mark := [.root,.stem 0 0,.stem 0 1,.stem 0 3,.stem 0 2,.aux 0 0 true,.aux 0 0 false]
private theorem ok1490 : backed 7 g1490 label1490 right1490 = true := by decide +kernel
private def label1491 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 2 true,.aux 0 2 true]
private def right1491 : List Mark := [.root,.stem 0 3,.stem 0 0,.stem 0 2,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1491 : backed 7 g1491 label1491 right1491 = true := by decide +kernel
private def label1492 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 1 true,.aux 0 1 true]
private def right1492 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 0,.stem 0 1,.aux 0 0 true,.aux 0 0 false]
private theorem ok1492 : backed 7 g1492 label1492 right1492 = true := by decide +kernel
private def label1493 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 true]
private def right1493 : List Mark := [.root,.stem 0 3,.stem 0 2,.stem 0 1,.stem 0 0,.aux 0 0 true,.aux 0 0 false]
private theorem ok1493 : backed 7 g1493 label1493 right1493 = true := by decide +kernel
theorem sym1488 {T : Triangle} {B : ℝ} (h : Paid T 7 B) : part1488.done (Solved 7 T B) :=
  (Book.pair 1491 (Book.pair 1489 (by_marks (by decide) h ok1488) (Book.pair 1490 (by_marks (by decide) h ok1489) (by_marks (by decide) h ok1490))) (Book.pair 1492 (by_marks (by decide) h ok1491) (Book.pair 1493 (by_marks (by decide) h ok1492) (by_marks (by decide) h ok1493))))

end MelissenBridge.Graphs.C7
