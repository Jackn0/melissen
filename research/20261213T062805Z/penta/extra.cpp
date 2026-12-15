#include "extra_header.inc"
int main(int argc,char **argv){
  if(argc!=6)return 2;
  auto b=V(atoi(argv[1]))/1000;
  V goal=V(atoi(argv[2]))/1000;
  int lo=atoi(argv[3]),hi=atoi(argv[4]);
  SCALE=atoi(argv[5]);
  vector<Item> B={{true,1,0,1,b},{true,1,0,4,b},{true,1,1,4,b},{false,1,0,1,4},{false,goal,0,1,1}};
  if(!projected(B,lo,hi))return 1;
  return 0;
}
