// disk_fsm.scad — Mechanical FSM with 6 disks
$fn = 64;

module disk(faces, radius, thickness) {
    difference() {
        cylinder(r=radius, h=thickness, center=true);
        for (i = [0 : faces - 1]) {
            rotate([0, 0, i * 360 / faces])
                translate([radius, 0, 0])
                    cube([2, 2, thickness + 1], center=true);
        }
    }
}

module axle(length, radius) {
    cylinder(r=radius, h=length, center=true);
}

module assembly() {
    axle(120, 2);
    translate([0, 0, -50]) disk(504, 40, 3);
    translate([0, 0, -35]) disk(168, 32, 3);
    translate([0, 0, -20]) disk(24, 24, 3);
    translate([0, 0, -5])  disk(21, 22, 3);
    translate([0, 0, 10])  disk(7, 16, 3);
    translate([0, 0, 25])  disk(3, 12, 3);
}

assembly();
