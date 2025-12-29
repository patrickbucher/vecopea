# vecopea

Verify Exit Code and Output of Programs Expecting Arguments

## Example

Program that sums up numbers (`sum.c`):

```c
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[])
{
    int i, x, sum;

    sum = 0;
    for (i = 0; i < argc; i++) {
        x = atoi(argv[i]);
        sum += x;
    }
    printf("%d\n", sum);

    return 0;
}
```

Compile it:

    make sum

Test table in `sum_tests.txt`:

    1 = 1 ? 0
    1 2 = 3 ? 0
    1 2 3 = 6 ? 0
    1 2 3 4 = 10 ? 0
    1 2 x ? 1

Usage:

    awk -v output=verbose -v prog=./sum -f vecopea.awk sum_tests.txt

Output:

    ./sum 1 2 x expected status 1 got 0
    2 ok
    3 ok
    4 ok
    5 err
    1 ok
    total 4 ok; 1 err

