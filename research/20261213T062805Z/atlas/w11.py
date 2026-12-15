"""Replay four/angle.py without materializing all input graphs at once."""
import stream, angle,sector,sys,ctypes as C
def events(n):
    for i,g in enumerate(stream.read(n)):
        if i and i%10000==0:print('progress',i,flush=True)
        yield g
    if i+1!=stream.cores.primitive(n):raise ArithmeticError("incomplete")
angle.load=events
sector.dll=C.CDLL(sys.argv[1])
sector.dll.predict.argtypes=[C.c_int,C.c_int,C.POINTER(C.c_int),C.c_int,C.c_double,C.c_int,C.POINTER(C.c_double)]
angle.run(11,12,True,False)

