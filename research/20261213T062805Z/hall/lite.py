from fit import *
import fit
def angle(a,y,mode):
 terms=[a,a*a,a**3,np.sqrt(a),a**1.5]
 n=mode//10
 return np.array([f for i,f in enumerate(terms) if (n>>i)&1])
fit.ang=angle
if __name__=='__main__':
 t=1/int(sys.argv[1])
 for s in [1,2,3,4,5,7,8]:
    for d in [0,1,2]:
        mode=s*10+d
        print('coeff',mode,fit.guess(t,mode,30,2500),flush=True)
