from cover import *
from multiprocessing import Pool
def do(arg):
    n,i=arg
    run(n,i,True)
if __name__=='__main__':
    with Pool(8) as p:
        for n in (5,6):
            Path('certs',f'n{n}').mkdir(exist_ok=True)
            todo=[(n,i) for i,(g,sy) in enumerate(readcat(n)) if not sy]
            p.map(do,todo,chunksize=5)

