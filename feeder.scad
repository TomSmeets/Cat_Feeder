// Feeder box dimensions
box_sx = 200; // Width
box_sy = 150; // Depth
box_sz = 250; // Height

// Wall thickness
thickness = 2;

// Bolt hole width (Fits a M4 well)
bolt_size = 4.5;

// Distance from the side where to start the slots
front_slot_distance = 14;

// Distance from the side where to start the bolt holes on the side
// Added some margin to allow for a better fit.
side_slot_distance = front_slot_distance + 2;

// A big number, useful for 'difference' operations
inf = 400;

// Front and back side (placed flat on the ground)
module front() {
	difference() {
		// Create a rectangular base plate
		cube([box_sx, box_sz, thickness], center=true);

		// Allow for adjustment by cutting two slots on each side
		translate([-box_sx/2 + front_slot_distance, 0, 0]) cube([bolt_size, box_sz - front_slot_distance*2, inf], center=true);
		translate([+box_sx/2 - front_slot_distance, 0, 0]) cube([bolt_size, box_sz - front_slot_distance*2, inf], center=true);
	}

	// Increase stability by adding support in the center of the slots
	cube([box_sx, box_sz/16, thickness], center=true);
}

// Side part (placed flat on the ground)
module side() {
	// Amount of increased width to fit 'around' the front and back
	extra_size = thickness*2;
	side_sy = box_sy + extra_size*2;

	// Base plate of the side
	cube([side_sy + thickness, box_sz, thickness], center=true);

	difference() {
		// Two tabs on the sides
		union() {
			translate([-side_sy/2, 0, side_slot_distance]) cube([thickness, box_sz, side_slot_distance*2], center=true);
			translate([+side_sy/2, 0, side_slot_distance]) cube([thickness, box_sz, side_slot_distance*2], center=true);
		}

		// Add bolt holes in the center
		for(i = [0, 1]) {
			translate([0, box_sz/2 - front_slot_distance - bolt_size - box_sz/2*i, side_slot_distance])
			rotate([0, 90, 0]) cylinder(h=inf, d=bolt_size, center=true);
		}
	}
}

// Top cover (upside down)
module top() {
	margin   = thickness*2;
	overhang = thickness*2;
	height   = thickness*4;
	translate([0, -overhang, -(height + thickness) / 2])
		cube([box_sx + overhang*2, box_sy + overhang, thickness], center=true);
	cube([box_sx, box_sy - margin, height], center=true);
}

// Bottom cover including a ramp
module bottom() {
	ramp_slope   = 30;
	extra_length = 100;

	margin   = thickness*2;
	overhang = thickness*2;
	height   = thickness*4;
	translate([0, extra_length/2 - overhang,-(height + thickness) / 2])
		cube([box_sx + overhang*2, box_sy + extra_length, thickness], center=true);

	// Create slope
	difference() {
		// Pillar
		translate([0, 0, box_sz/2])
		cube([box_sx, box_sy - margin, height + box_sz], center=true);

		// Rotated part to remove
		translate([0, box_sy/2 - margin/2,-thickness*2])
		rotate([-ramp_slope,0,0])
		translate([-inf/2,-inf,0])
		cube([inf, inf, inf]);
	}

	translate([box_sx/2 + overhang,            -box_sy/2-thickness*3, -thickness*3]) cube([thickness, box_sy+extra_length+thickness*2, 10]);
	translate([-box_sx/2 - overhang-thickness, -box_sy/2-thickness*3, -thickness*3]) cube([thickness, box_sy+extra_length+thickness*2, 10]);
	translate([-box_sx/2-overhang-thickness,-box_sy/2-thickness*3,-thickness*3]) cube([box_sx+overhang*2+thickness*2,thickness,10]);
	translate([-box_sx/2-overhang-thickness,box_sy/2-thickness*2+extra_length,-thickness*3]) cube([box_sx+overhang*2+thickness*2,thickness,10]);
}

// A preview of how the pieces should be assembled
module preview() {
	// How "disassembled" it should be
	d = 2;

	// Front panel adjustment
	h = 30;

	// Render the parts
	translate([0,-box_sy/2, 0]) rotate([90,0,0]) front();
	translate([0, box_sy/2, h]) rotate([90,0,0]) front();
	translate([ box_sx/2 + d,0,0]) rotate([90,0,-90]) color("red") side();
	translate([-box_sx/2 - d,0,0]) rotate([90,0,90]) color("red") side();
	translate([0,0, box_sz/2 + d]) rotate([0, 180,0]) top();
	translate([0,0,-box_sz/2 - d]) bottom();
}

// Uncomment which part you want to view (or the whole assembled version)
preview();
// front();
// side();
// top();
// bottom();
