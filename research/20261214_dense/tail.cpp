// H_t comparisons for the first two wall insertions, using the project's
// static-shape projection bound. The first is also in strip_aux.cpp, mode 2.
#include "helper.hpp"

int main(){
    SCALE=4;
    const V a=V(36)/10,b=V(81)/10;
    const vector<Item> first={{true,1,0,1,a},{true,1,0,1,a},{true,1,1,1,a},
                              {false,V(1065)/1000,0,1,1}};
    const vector<Item> second={{true,1,0,1,b},{true,1,0,4,b},{true,1,1,4,b},
                               {false,1,0,1,4},{false,V(14)/1000,0,1,1}};
    for(const auto &test : {first,second}){
        if(!finite_check(test,V(1)/10) || !projected(test,10,36,7))return 1;
    }
    puts("PASS both H_t lower bounds for 0 < t <= 1/10");
    return 0;
}
