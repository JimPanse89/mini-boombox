// Mini Boombox | GC01 | millimetres
// The neutral shell and all five printable part types. No external files required.
// Select a single part to export, or use layout to see all six pieces.
// The colour artwork is stored separately as modifiers in the themed 3MF projects.

part = "layout"; // [layout, assembly, shell, back, clip, bracket, button]
// Measure the outer metal rim of the speaker, excluding the magnet.
rim_height = 2.0; // [0.5:0.1:4.5]
// Extra length on the back of the button cap.
button_stem = 0.35; // [0:0.05:1.5]

/* [Hidden] */
$fn=48;

// Case and fitting parameters
W=66; H=52; D=20; corner=4;
wall=2.2; face=2.4; lid_t=2.4;
post_x=23.5; post_y=23.05; post_d=5.6;
pilot3=2.55; clearance3=3.4;
sp_x=-11; sp_y=0;
speaker_d=36; speaker_clearance=0.6; speaker_depth=5;
speaker_boss_offset=21.0;
speaker_boss_height=face+speaker_depth+0.05;
button_x=21; button_y=-1;
button_hole=11.0; cap_d=10.4; cap_flange_d=15.2;
button_protrude=1.0; flange_t=1.5;
// Switch PCB 23 x 13 x 6, cable end 15 mm from actuation centre.
switch_bridge_bottom=10.55; switch_bridge_t=1.8;
switch_upper=[6.9,20]; switch_lower=[0,-15.5];
switch_hole_pitch=9.8; switch_hole_y=15-4.3; // estimated from photo
// Rear plate as seen from INSIDE, cell holders visible:
pcb_w=50; pcb_h=40; pcb_x=-29.6; pcb_y=-20;
pcb_thickness=4; pcb_standoff=1.6;
pcb_hole_edge_x=1.65; pcb_hole_edge_y=1.75; // estimated from photo
pcb_pilot=1.35;
pilot2=1.65; clearance2=2.35;
// USB on left edge of board; begins 7 mm from upper end, 10 mm wide.
port_y=pcb_y+pcb_h-7-10/2;
port_w=15.4; port_h=9.0;
port_plug_w=13.5; port_plug_h=6.8;
usb_local_z=lid_t+pcb_standoff+1.9; // centre estimate, board installed

module rr2(w,h,r) {
    offset(r=r) square([w-2*r,h-2*r],center=true);
}
module rr(w,h,r,dep) {
    linear_extrude(height=dep) rr2(w,h,r);
}
module cylinder_at(x,y,z,d,h) {translate([x,y,z]) cylinder(d=d,h=h,$fn=d<4?20:48);}
module handle() {
    // 36x11 mm carrying-handle silhouette, integral with body; opening is decorative.
    translate([0,H/2+3.5,0]) linear_extrude(height=9)
    difference() {
       rr2(36,15,4);
       translate([0,2,0]) rr2(25,5.8,2.8);
    }
}
module front_holes() {
    // hexagonally spaced perforations, 2.35 mm diameter
    for (row=[-3:3],col=[-3:3]) {
      x=col*4.1+(abs(row)%2)*2.05;
      y=row*3.55;
      if(sqrt(x*x+y*y)<14.8) cylinder_at(sp_x+x,sp_y+y,-0.5,2.35,face+1);
    }
    cylinder_at(button_x,button_y,-0.5,button_hole,face+1);
}
module port_cut() {
    translate([-W/2-0.6,port_y-port_w/2,D-port_h])
      cube([wall+1.2,port_w,port_h+0.5]);
}
module rear_screw_posts() {
    for(x=[-post_x,post_x],y=[-post_y,post_y])
      cylinder_at(x,y,face-0.05,post_d,D-face+0.05);
}
module rear_screw_pilots() {
    for(x=[-post_x,post_x],y=[-post_y,post_y])
      cylinder_at(x,y,D-10,pilot3,10.5);
}
module speaker_seat() {
    translate([sp_x,sp_y,face-0.08])
    difference() {
      cylinder(d=speaker_d+speaker_clearance+3.2,h=3.5);
      translate([0,0,-0.2]) cylinder(d=speaker_d+speaker_clearance,h=4);
      // wire exits towards cavity center
      translate([speaker_d/2-7,-11,-0.2]) cube([13,22,4.2]);
    }
    for(s=[-1,1])
      cylinder_at(sp_x,sp_y+s*speaker_boss_offset,face-0.05,5.5,
          speaker_boss_height-face+0.05);
}
module speaker_pilots() {
    for(s=[-1,1])
      cylinder_at(sp_x,sp_y+s*speaker_boss_offset,face+0.5,pilot2,speaker_boss_height-face+0.3);
}
module button_bosses() {
    for(q=[switch_upper,switch_lower])
      cylinder_at(button_x+q[0],button_y+q[1],face-0.05,5.4,
        switch_bridge_bottom-face+0.05);
}
module button_pilots() {
    for(q=[switch_upper,switch_lower])
      cylinder_at(button_x+q[0],button_y+q[1],face+0.5,pilot2,
        switch_bridge_bottom-face+0.5);
}
module body_raw() {
    difference() {
      union() {
        difference() {
          rr(W,H,corner,D);
          translate([0,0,face]) rr(W-2*wall,H-2*wall,max(1,corner-wall),D-face+0.6);
        }
        difference() {
          handle();
          translate([0,0,face]) rr(W-2*wall,H-2*wall,max(1,corner-wall),D-face+0.6);
        }
        rear_screw_posts(); speaker_seat(); button_bosses();
      }
      front_holes(); port_cut(); rear_screw_pilots(); speaker_pilots(); button_pilots();
    }
}
// Lid geometry is authored in its PRINT orientation, exterior down.
// To assemble with body STL, turn over around Y (left/right flip).
module lid_port_tongue() {
    difference() {
      translate([-W/2+0.18,port_y-port_w/2+0.24,lid_t-0.06])
        cube([wall-0.03,port_w-0.48,port_h-0.24+0.06]);
      translate([-W/2-0.4,port_y-port_plug_w/2,usb_local_z-port_plug_h/2])
        cube([wall+1.1,port_plug_w,port_plug_h]);
    }
}
module pcb_mounts() {
    // Screw pads support the PCB bottom at its two measured hole positions.
    for(x=[pcb_x+pcb_hole_edge_x,pcb_x+pcb_w-pcb_hole_edge_x])
      translate([x,pcb_y+pcb_hole_edge_y,lid_t-0.04]) rr(5.2,5.2,1.3,pcb_standoff+0.04);
    // Opposite edge rests on two small insulating standoffs, no loading of batteries.
    for(x=[pcb_x+2.5,pcb_x+pcb_w-2.5])
      translate([x,pcb_y+pcb_h-2.1,lid_t-0.04]) rr(3.2,3.2,.7,pcb_standoff+0.04);
}
module pcb_pilots() {
    for(x=[pcb_x+pcb_hole_edge_x,pcb_x+pcb_w-pcb_hole_edge_x])
      cylinder_at(x,pcb_y+pcb_hole_edge_y,0.95,pcb_pilot,lid_t+pcb_standoff-0.65);
}
// Vertical support-free closure hole. Flat-head/round-head screws use
// a flat exterior seat; countersunk screws use the optional 45-degree cone.
module lid_closure_hole(x,y,countersink=false){
  cylinder_at(x,y,-0.3,clearance3,lid_t+1);
  translate([x,y,-0.01])
    cylinder(d1=countersink?6.15:4.2,d2=clearance3,
             h=countersink?(6.15-clearance3)/2+.01:.41,$fn=48);
}
module rear_lid(drill=false,countersink=false) {
    difference() {
      union() {
        rr(W,H,corner,lid_t);
        // Right-side centring tabs; left inner side occupied by PCB.
        for(y=[-13,12]) translate([W/2-wall-1.6,y,lid_t-0.03]) cube([1.0,6,1.5]);
        for(y=[-1,1]) translate([-8,y*(H/2-wall-0.85)-0.4,lid_t-0.03]) cube([16,0.8,1.5]);
        lid_port_tongue();
        pcb_mounts();
      }
      for(x=[-post_x,post_x],y=[-post_y,post_y]) {
        lid_closure_hole(x,y,countersink);
      }
      if(!drill) pcb_pilots();
    }
}
// V2.1 clamp with continuous arm and lowered contact land.
// Rim height is measured from the front contact plane to the top of
// the OUTERMOST metal rim (not the magnet). The boss is unchanged.
// Different gaps let the screw pull the contact land down to the rim.
// Print upside down, with the flat arm on the bed and land pointing up.
module speaker_clip(rim_h=rim_height) {
  arm_h=2.2;
  step=(speaker_boss_height-face)-rim_h;
  difference(){
    union(){
      linear_extrude(height=arm_h)
        hull(){
          translate([0,speaker_boss_offset]) circle(d=5.6);
          intersection(){
            difference(){circle(r=18.15);circle(r=16.65);}
            square([9,40],center=true);
            translate([-20,0]) square([40,40]);
          }
        }
      // Contact entirely within the speaker seat (radius 18.3).
      // Narrow enough to avoid the boss, long enough to contact outer rim.
      translate([0,0,-step]) linear_extrude(height=step+0.06)
        intersection(){
          difference(){circle(r=18.12);circle(r=16.65);}
          translate([-4.5,0]) square([9,25]);
        }
    }
    cylinder_at(0,speaker_boss_offset,-0.2,clearance2,arm_h+0.4);
  }
}
module print_clip(rim_h) {
  translate([0,-19.5,2.2]) mirror([0,0,1]) speaker_clip(rim_h);
}

module slot(x,y,w=2.15,len=3.8,h=3) {
    translate([x,y,-.2]) hull(){
      translate([0,-(len-w)/2,0]) cylinder(d=w,h=h);
      translate([0,(len-w)/2,0]) cylinder(d=w,h=h);
    }
}
module switch_bridge() {
    difference(){
      linear_extrude(height=switch_bridge_t)
        hull(){
          translate([0,2.5]) rr2(15.1,25.0,2);
          translate(switch_upper) circle(d=5.2);
          translate(switch_lower) circle(d=5.6);
        }
      for(q=[switch_upper,switch_lower]) cylinder_at(q[0],q[1],-0.2,clearance2,3);
      // PCB mounting, two elongated holes allow correction along PCB length.
      for(x=[-switch_hole_pitch/2,switch_hole_pitch/2]) slot(x,switch_hole_y);
    }
}
module cap(stem=button_stem) {
    union() {
      cylinder(d=cap_d,h=face+button_protrude+0.03);
      translate([0,0,face+button_protrude]) cylinder(d=cap_flange_d,h=flange_t);
      if(stem>0) translate([0,0,face+button_protrude+flange_t-0.04]) cylinder(d=5.2,h=stem+0.04);
    }
}

// Print the exterior face down. In this view the play button sits on the left.
module shell() { mirror([1,0,0]) body_raw(); }
module bracket() { mirror([1,0,0]) switch_bridge(); }

module layout() {
    translate([-38,0,0]) shell();
    translate([38,0,0]) rear_lid();
    translate([-40,-44,0]) rotate([0,0,90]) bracket();
    translate([0,-44,0]) cap();
    for (x=[20,40]) translate([x,-44,0]) print_clip(rim_height);
}

// Front view of the fitted parts. Electronics and screws are omitted.
module assembly() {
    rotate([0,180,0]) {
        color("Indigo") shell();
        color("Pink") translate([-button_x,button_y,-button_protrude]) cap();
        color("Pink") translate([-button_x,button_y,switch_bridge_bottom]) bracket();
        for (a=[0,180])
            color("Pink") translate([-sp_x,sp_y,speaker_boss_height])
                rotate([0,0,a]) speaker_clip(rim_height);
        color("Indigo") translate([0,0,D+lid_t]) rotate([0,180,0]) rear_lid();
    }
}

if      (part=="layout")   layout();
else if (part=="assembly") assembly();
else if (part=="shell")    shell();
else if (part=="back")     rear_lid();
else if (part=="clip")     print_clip(rim_height);
else if (part=="bracket")  bracket();
else if (part=="button")   cap();
else assert(false, str("Unknown part ", part));
