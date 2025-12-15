#include <stdio.h>

// Declare the assembly entry point
extern void asm_main(void);

int main()
{
    asm_main();   // Call into your assembly program
    return 0;
}