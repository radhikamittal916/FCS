#include <stdio.h>
#include <stdlib.h>

int main(void) {
    int *ptr = malloc(5 * sizeof(int));
    if (ptr == NULL) {
        printf("Memory allocation failed.\n");
        return 1;
    }
    printf("Memory allocated successfully.\n");
    for (int i = 0; i < 5; i++) ptr[i] = (i + 1) * 10;
    printf("Allocated memory values:\n");
    for (int i = 0; i < 5; i++) printf("%d ", ptr[i]);
    free(ptr);
    printf("\nMemory released successfully.\n");
    return 0;
}
