#define _DEFAULT_SOURCE
#include <stdio.h>
#include <unistd.h>

int main(void) {
    void *initial = sbrk(0);
    printf("Initial program break: %p\n", initial);

    void *allocated = sbrk(100);
    if (allocated == (void *)-1) {
        perror("sbrk allocation failed");
        return 1;
    }
    printf("Memory allocated successfully.\n");
    printf("Allocated memory starts at: %p\n", allocated);
    printf("New program break: %p\n", sbrk(0));

    if (sbrk(-100) == (void *)-1) {
        perror("sbrk release failed");
        return 1;
    }
    printf("Memory released successfully.\n");
    return 0;
}
