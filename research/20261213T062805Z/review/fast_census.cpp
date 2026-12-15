// Independent BFS check of a rooted oriented triangular face inventory.
#include <algorithm>
#include <iostream>
#include <string>
#include <stdexcept>
#include <vector>
#include <cstdint>
using namespace std;
using Key=__uint128_t;
void require(bool ok){if(!ok)throw runtime_error("invalid census");}
constexpr int N=16;
Key verify(const string&s,int n){
    int F=2*n+1,V=n+3;
    int t[N][N]{};unsigned mask[N]{};
    auto put=[&](int x,int y,int z){
        require(!t[x][y]);t[x][y]=z+1;mask[x]|=1u<<y;
    };
    size_t i=0;
    auto hit=[&](char c){require(i<s.size()&&s[i++]==c);};
    auto next=[&](){
        int k=0;size_t j=i;
        while(i<s.size()&&s[i]>='0'&&s[i]<='9'){
            k=10*k+s[i++]-'0';require(k<V);
        }
        require(i>j);return k;
    };
    hit('[');
    for(int f=0;f<F;f++){
        if(f)hit(',');
        hit('[');int x=next();hit(',');int y=next();hit(',');int z=next();hit(']');
        require(x!=y&&y!=z&&z!=x);
        put(x,y,z);put(y,z,x);put(z,x,y);
    }
    hit(']');require(i==s.size());
    put(0,2,1);put(2,1,0);put(1,0,2);
    for(int x=0;x<V;x++){
        unsigned link=mask[x],visited=0;
        require(__builtin_popcount(link)>=4);
        int j=__builtin_ctz(link),y=j;
        do{
            require(!(visited&(1u<<y)));
            visited|=1u<<y;
            require(t[x][y]&&t[y][x]);
            unsigned third=(1u<<(t[x][y]-1))|(1u<<(t[y][x]-1));
            require(__builtin_popcount(third)==2&&(link&mask[y])==third);
            y=t[x][y]-1;
        }while(y!=j);
        require(visited==link);
    }
    int name[N]={0,1,2},top=3,p=0,k=1;
    int a[2*N*2]{},b[2*N*2]{};b[0]=1;
    unsigned done[N]{};
    done[0]=1<<2;done[2]=1<<1;done[1]=1;
    Key key=0;
    while(p<k){
        int x=a[p],y=b[p++];
        if(done[x]&(1u<<y))continue;
        require(t[x][y]);
        int z=t[x][y]-1;
        if(z&&!name[z])name[z]=top++;
        require(name[z]<16);
        key=(key<<4)|unsigned(name[z]);
        done[x]|=1u<<y;done[y]|=1u<<z;done[z]|=1u<<x;
        require(k+1<4*N);
        a[k]=x;b[k++]=z;
        a[k]=z;b[k++]=y;
    }
    require(top==V&&k==1+2*F);
    for(int j=0;j<V;j++)require(done[j]==mask[j]);
    return key;
}
int main(int argc,char**argv){
   require(argc==3);
   int n=atoi(argv[1]),expected=atoi(argv[2]);
   require(n>=3&&n<=13&&expected>0);
   ios::sync_with_stdio(false);cin.tie(nullptr);
   vector<Key> keys;keys.reserve(expected);
   string line;
   while(getline(cin,line))keys.push_back(verify(line,n));
   require(int(keys.size())==expected);
   sort(keys.begin(),keys.end());
   require(adjacent_find(keys.begin(),keys.end())==keys.end());
   cout<<"PASS census "<<n<<" "<<keys.size()<<" unique BFS keys"<<endl;
}
