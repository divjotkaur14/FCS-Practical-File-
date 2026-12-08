#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main()
{
    void *before = sbrk(0);
    printf("Program break before malloc : %p\n", before);

    int *arr = (int *)malloc(10 * sizeof(int));
    if (arr == NULL) {
        perror("malloc failed");
        return 1;
    }
    for (int i = 0; i < 10; i++)
        arr[i] = i * i;

    printf("malloc(40 bytes) returned  : %p\n", (void *)arr);
    printf("Program break after malloc : %p\n", sbrk(0));

    void *old = sbrk(4096);
    printf("sbrk(4096) returned old brk : %p\n", old);
    printf("Program break after sbrk    : %p\n", sbrk(0));

    printf("arr[9] = %d\n", arr[9]);
    free(arr);
    printf("Memory freed with free()\n");
    return 0;
}
