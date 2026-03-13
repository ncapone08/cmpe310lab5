#include <stdio.h>

extern int endTask();

int main(){
    int result = endTask();
    printf("The result is %d\n", result);
    return 0;
}