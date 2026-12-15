import random
random.seed(214731)
for a in range(1,61):
  for b in range(a,(180-a)//2+1): print("tri",a,b,0,1024)
for _ in range(5000):
    a=10**random.uniform(-3,1.77)
    b=min(90-a/2,a*10**random.uniform(0,5))
    print("tri",a,b,0,1024)
    print("tri",a,random.uniform(a,90-a/2),0,1024)
for i in range(-30,0):
 for a in (10**(i*0.1),180-10**(i*0.1)):
    print("wedge",a,0,0,10000)
for i in range(1,1800):
    print("wedge",i/10,0,0,10000)
for _ in range(10000):
    b=10**random.uniform(-8,0)
    a=b*random.choice([0,random.random(),10**random.uniform(-8,0)])
    print("cusp",a,b,1,1024)
for mode,args in [("cusp","1 1 1"),("cusp","0 1 1"),("tri","60 60 0"),("tri","1 1 0"),("wedge","60 0 0"),("wedge","1 0 0"),("wedge","179 0 0")]:print(mode,args,250000)
