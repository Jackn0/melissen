from coupled import *
for k,n in [(100,40),(500,34),(1000,36),(2000,36),(5000,29)]:
    for K in ((1,1,1),(0,1,1),(0,1,3),(0,1,10)):
        x=attempt(K,k,n=n,m=50,track=False)
