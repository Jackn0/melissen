#pragma once
/*
Compares squared-radii prefixes for the octahedral seed and greedy completions.
Use inputs "tri A B 0 N", "wedge A 0 0 N", "cusp a b c N".
Alternative enumeration also allows removing seed circles as desired.
*/
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <iostream>
#include <iomanip>
#include <queue>
#include <vector>
using namespace std;
using D=double;
struct State{
  D k,a,b,c;
  bool operator<(const State& v)const{return k>v.k;}
};
struct Pool {
  priority_queue<State> q;
  void seed(D x){q.push({x,-1,0,0});}
  void wedge(D k,D u){q.push({k*u,-2,u,0});}
  void cusp(D a,D b,D c){D t=a+b+c+2*sqrt(a*b+b*c+c*a); q.push({t,a,b,c});}
  D pop(){
      auto [k,a,b,c]=q.top();q.pop();
      if(a==-2){
        wedge(k,b);cusp(0,k/b,k);cusp(0,k/b,k);
      }else if(a!=-1){
        cusp(a,b,k);cusp(a,k,c);cusp(k,b,c);
      }
      return 1/k;
  }
};
using Arr=array<D,3>;
D rad(D x){return x*acos(-1)/180;}
D growth(D a){return pow((1+sin(a/2))/cos(a/2),2);}
