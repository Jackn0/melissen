import random
random.seed(139811)
for aa in range(1,61):
    for bb in range(aa,(180-aa)//2+1):print(aa,bb,256)
for _ in range(5000):
    a=10**random.uniform(-2.5,1.78)
    if a>60:a=180-a*2
    b=random.uniform(a,90-a/2)
    print(a,b,256)
for _ in range(500):
    a=10**random.uniform(-1,1.75)
    b=random.uniform(a,90-a/2)
    print(a,b,10000)
for a,b in [(60,60),(1,1),(15,65),(30,60),(45,45),(2,75),(15,29)]:print(a,b,100000)
