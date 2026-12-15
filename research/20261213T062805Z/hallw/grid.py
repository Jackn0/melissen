from optimize import *
def grade(t,s,ls,Kdelta=.010,size=120):
 K=.2*t+Kdelta
 x=trial(t,s,K,ls,size)
 w,a,b,i,j=[q[0] for q in x[2]]
 m=7 if s>=.2 else 6 if s>=.16 else 5 if s>=.135 else 4
 return min(w,i,j,2*a+2*b+i+j+(2*m-6)*min(w,i,j)-1.5*t*t*atanh(s))
if __name__=='__main__':
 for s in [.000001,.025,.05,.08,.1,.11,.119,.125,.13,.134999,.137,.145,.151,.15999,.16,.18,.19999,.2,.215,.225,.24]:
    print(s,*[tuple(round(f,6) for f in min((grade(t,s,L),t) for t in np.arange(.2,.2501,.002))) for L in [.009,.011,.013,.015]],flush=True)
