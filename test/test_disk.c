#include <stdio.h>
#include <stdint.h>

typedef struct {
    uint32_t d504, d168, d24, d21, d7, d3, dir, step, mode;
} DiskState;

extern uint32_t tick(DiskState*);

static void run_mode(uint32_t mode, const char* name, int steps) {
    DiskState s = {1, 1, 1, 0, 1, 1, 0, 0, mode};
    printf("\n=== Mode %u: %s ===\n", mode, name);
    for (int i = 0; i < steps; i++) {
        uint32_t closed = tick(&s);
        if (i < 5 || i % 7 == 0 || closed) {
            printf("step=%3u d504=%3u d168=%3u d24=%2u d21=%2u d7=%u d3=%u dir=%u%s\n",
                   s.step, s.d504, s.d168, s.d24, s.d21, s.d7, s.d3, s.dir,
                   closed ? " CLOSED" : "");
        }
        if (closed) break;
    }
}

int main(void) {
    run_mode(0, "FAST (every 7)", 30);
    run_mode(1, "SLOW (every 21)", 30);
    return 0;
}
