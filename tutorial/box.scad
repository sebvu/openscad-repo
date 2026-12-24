carLength = 165;
carWidth = 68;
carHeight = 40;

cube([carLength, carWidth, carHeight], center=true);
translate([10, 0, carHeight - 25]) {
  cube([carLength / 1.8, carWidth, carHeight], center=true);
}

translate([carWidth, 0, 0]) {
  cylinder(h=10, r=15);
}
