import random
random.seed(926388)
for a in range(1,61,2):
  for b in range(a,(180-a)//2+1,2): print("tri",a,b,0,256)
for a in [0.01,0.03,0.1,0.3,0.5,1,2,5,10,15,20,30,40,45,50,55,60]:
    for b in [a,a*1.01,a*1.1,1.5*a,2*a,2.1*a,3*a,4*a,10*a,30,40,45,60,75,90-a/2]:
        if a<=b<=90-a/2:print('tri',a,b,0,512)
for i in range(1,360):print('wedge',i/2,0,0,512)
for i in range(-20,0):
    for a in (10**(i/10),180-10**(i/10)):print('wedge',a,0,0,1024)
for t in range(60):
    b=10**(-t/10)
    for a in [0,b*b,b/2,b,b/10]:print('cusp',a,b,1,1024)
for _ in range(200):
    b=10**random.uniform(-6,0)
    print('cusp',random.random()*b,b,1,2048)
for a in [60,30,10,1,0.1]:
    print('tri',a,a,0,4096)
    print('tri',a,90-a/2,0,4096)
    print('wedge',a,0,0,4096)
    print('wedge',180-a,0,0,4096)
