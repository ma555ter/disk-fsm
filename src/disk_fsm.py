#!/usr/bin/env python3
"""Mechanical FSM with two flip modes: every 7 or every 21 steps."""

MODE_FAST = 0
MODE_SLOW = 1

class DiskFSM:
    def __init__(self, mode=MODE_SLOW):
        self.d504 = 1
        self.d168 = 1
        self.d24  = 1
        self.d21  = 0
        self.d7   = 1
        self.d3   = 1
        self.dir  = 0
        self.step = 0
        self.mode = mode

    def tick(self):
        self.d504 = (self.d504 + 1) % 504
        self.d168 = (self.d168 + 3) % 168
        self.d24  = (self.d24 + 21) % 24
        self.d21  = (self.d21 + 1) % 21
        self.d7   = (self.d7 + 1) % 7
        self.d3   = (self.d3 + 168) % 3

        if self.mode == MODE_FAST:
            flip = (self.d7 == 0)
        else:
            flip = (self.d21 == 0)

        if flip:
            self.dir ^= 1

        self.step += 1
        return 1 if self.d504 == 0 else 0

    def __repr__(self):
        return (f"step={self.step:3d} mode={self.mode} d504={self.d504:3d} "
                f"d168={self.d168:3d} d24={self.d24:2d} d21={self.d21:2d} "
                f"d7={self.d7} d3={self.d3} dir={self.dir}")


if __name__ == "__main__":
    for mode, name in [(MODE_FAST, "FAST (every 7)"),
                       (MODE_SLOW, "SLOW (every 21)")]:
        print(f"\n=== Mode {mode}: {name} ===")
        fsm = DiskFSM(mode)
        for i in range(30):
            closed = fsm.tick()
            if i < 5 or i % 7 == 0 or closed:
                print(fsm, "CLOSED" if closed else "")
            if closed:
                break
