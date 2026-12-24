/* SECTION 1: GENERIC SHAPES
sphere(d=10);
// this is a comment

// this is a cylinder
cylinder(h=30, r=10, center=true);

// cylinder cone
cylinder(h=30, r1=10, r2=5);
*/

/* SECTION 2: GENERIC SHAPE EXPANSIONS

// variables
boxLength = 20;
boxHeight = 15;
boxWidth = 8;

dimBox = [boxLength, boxHeight, boxWidth];

// x y z
cube(dimBox, center=true);

// special variables

// setting the 'roundness' of a shape via the amount of 'sides' it has when generating. 
// higher is a better approx, lower is lower approx
$fn = 16;

// uses the $fn value
translate(v=[0, 0, 25]) {
  sphere(r=10);
}

// can directly override
cylinder(h=20, r=5, $fn=5);
*/

/* SECTION 3: POLYHEDRON 
// height of pyramid
H = 10;

// length of square base sides
L = 20;

// defining multiple points around the base
A = [-L / 2, -L / 2, 0];
B = [L / 2, -L / 2, 0];
C = [L / 2, L / 2, 0];
D = [-L / 2, L / 2, 0];
// apex
E = [0, 0, H];

polyhedron(points=[A, B, C, D, E], faces=[[0, 1, 4], [1, 2, 4], [2, 3, 4], [3, 0, 4], [0, 1, 2, 3]]);
/*

/* SECTION 4: TRANSFORMATIONS AND HULL */
// ORDER DOES MATTER!

/* 
translate([20, 10, 0]) {
  // transforming x y z
  rotate([90, 0, 45]) {
    // rotating x y z
    scale([0.5, 1, 1]) {
      // scaling across the axis
      cylinder(h=15, r=10);
    }
  }
}

rotate([90, 0, 45]) {
  // transforming x y z
  translate([20, 10, 0]) {
    // rotating x y z
    scale([0.5, 1, 1]) {
      // scaling across the axis
      cylinder(h=15, r=10);
    }
  }
}
*/

// making an x with rounded ends
$fn = 60;
L = 100;
R = 5;

rotate([0, -45, 0])
  cylinder(h=L, r=R, center=true);

rotate([0, 45, 0])
  cylinder(h=L, r=R, center=true);

rotate([0, 45, 0]) {
  translate([L / 2, 0, 0]) {
    sphere(r=R);
  }
}

rotate([0, -45, 0]) {
  translate([L / 2, 0, 0]) {
    sphere(r=R);
  }
}

rotate([0, -90 - 45, 0]) {
  translate([L / 2, 0, 0]) {
    sphere(r=R);
  }
}

rotate([0, 90 + 45, 0]) {
  translate([L / 2, 0, 0]) {
    sphere(r=R);
  }
}

//end here https://www.youtube.com/watch?v=64-bF1KXZ0k
