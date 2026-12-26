// really shittily crafted overhang tests

baseX = 3;
baseY = 9;
baseZ = 5;

start = 1;
inc = 4;
end = inc * 8; // the 8 is also the amount of blocks to test

for (i = [start:inc:end]) {
  translate([0, baseY * (i / 3.5), 0]) {
    cube([baseX, baseY, baseZ]);
    translate([0, 0, baseZ]) {
      cube([baseX + i, baseY, 1]);
    }
  }
}
