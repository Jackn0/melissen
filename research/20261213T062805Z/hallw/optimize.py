from test import *
def slack(t,s,K,L,size=110):
 Q,loss,res=trial(t,s,K,L,size)
 w,a,b,i,j=[q[0] for q in res]
 x=min(w,i,j)
 actual=t*t*1.5*atanh(s)
 return min(w,i,j,Q+(loss-actual)+2*x)
if __name__=='__main__':
 for t in [.20,.21,.22,.23,.24,.25]:
  for s in [.00001,.025,.06,.09,.12,.15,.18,.21,.24]:
    val=max((slack(t,s,K,L,55),K,L) for K in np.linspace(.042,.064,12) for L in np.linspace(.004,.032,8))
    print(t,s,*[round(a,6) for a in val])
