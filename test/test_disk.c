#include <stdio.h>
#include <stdint.h>
#include <string.h>

typedef struct {
    uint32_t d504, d168, d24, d21, d7, d3, dir, step;
} DiskState;

extern uint32_t tick(DiskState*);

int main(void) {
    DiskState s = {1, 1, 1, 1, 1, 1, 0, 0};

    for (int i = 0; i < 504; i++) {
        uint32_t closed = tick(&s);
        if (i < 5 || i % 21 == 0 || closed) {
            printf("step=%3u d504=%3u d168=%3u d24=%2u d21=%2u d7=%u d3=%u dir=%u%s\n",
                   s.step, s.d504, s.d168, s.d24, s.d21, s.d7, s.d3, s.dir,
                   closed ? " CLOSED" : "");
        }
        if (closed) break;
    }

    if (s.d504 == 0 && s.d168 == 0 && s.d24 == 0 &&
        s.d21 == 0 && s.d7 == 0 && s.d3 == 0) {
        printf("OK: all disks at 0 after 504 steps\n");
    } else {
        printf("FAIL: closure mismatch\n");
        return 1;
    }
    return 0;
}
