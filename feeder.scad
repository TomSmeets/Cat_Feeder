sx = 200;
sy = 250;
sz = 150;

// sx = 100;
// sy = 100;
// sz =  40;

w = 2;
screw = 4.5;
inner_side_distance = 14;
side_distance = inner_side_distance + 2;

module front() {
	difference() {
	cube([sx, sy, w],center=true);
	translate([-sx/2+inner_side_distance,0,0]) cube([screw,  sy - inner_side_distance*2, 20],center=true);
	translate([+sx/2-inner_side_distance,0,0]) cube([screw,  sy - inner_side_distance*2, 20],center=true);
	}
	cube([sx, sy/16, w],center=true);
}

module side() {
	cube([sz+w*5, sy, w],center=true);

	difference() {
	union() {
	translate([-sz/2-w*2,0,side_distance]) cube([w, sy, side_distance*2],center=true);
	translate([+sz/2+w*2,0,side_distance]) cube([w, sy, side_distance*2],center=true);
	}

	for(i=[0,1]) {
		translate([0, sy/2 - inner_side_distance - screw - sy/2*i, side_distance]) rotate([0,90,0]) cylinder(h=sz*2,d=screw,center=true);
	}
	}
}

module top() {
	translate([0,-w*2,-w*2.5]) cube([sx + w*4, sz-w*2+w*4, w], center=true);
	cube([sx, sz-w*2, w*4], center=true);
}

module bottom() {
	translate([0,100/2-w*4,-w*2.5]) cube([sx + w*4, sz+100, w], center=true);
	difference() {
		translate([0,0,50]) cube([sx, sz-w*2, w*4+100], center=true);
		translate([0, sz/2-w,-w*2]) rotate([-10,0,0]) translate([-200,-400,0]) cube([400, 400, 400]);
	}
}

module preview() {
	translate([0,-sz/2,0]) rotate([90,0,0]) front();
	translate([0,sz/2,+30]) rotate([90,0,0]) front();
	translate([sx/2+2,0,0]) rotate([90,0,-90]) color("red") side();
	translate([-sx/2-2,0,0]) rotate([90,0,90]) color("red") side();
	translate([0,0,sy/2]) rotate([0, 180,0]) top();
	translate([0,0,-sy/2]) bottom();
}

// preview();
bottom();
// top();
// side();
// back();
// front();
