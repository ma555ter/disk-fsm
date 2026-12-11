#!/usr/bin/env python3
"""Mechanical FSM prototype: disks 504/168/24/21/7/3."""

class DiskFSM:
    def __init__(self):
        self.d504 = 1
        self.d168 = 1
        self.d24  = 1
        self.d21  = 0
        self.d7   = 1
        self.d3   = 1
        self.dir  = 0
        self.step = 0

    def tick(self):
        self.d504 = (self.d504 + 1) % 504
        self.d168 = (self.d168 + 3) % 168
        self.d24  = (self.d24 + 21) % 24
        self.d21 = (self.d21 + 1) % 21
        self.d7   = (self.d7 + 72) % 7
        self.d3   = (self.d3 + 168) % 3

        if self.d21 == 0:
            self.dir ^= 1

        self.step += 1

        if self.d504 == 0:
            return 1
        return 0

    def __repr__(self):
        return (f"step={self.step:3d} d504={self.d504:3d} d168={self.d168:3d} "
                f"d24={self.d24:2d} d21={self.d21:2d} d7={self.d7} d3={self.d3} dir={self.dir}")


if __name__ == "__main__":
    fsm = DiskFSM()
    print("Initial:", fsm)
    for i in range(504):
        closed = fsm.tick()
        if closed or i < 25 or i % 21 == 0:
            print(fsm, "CLOSED" if closed else "")
        if closed:
            break
