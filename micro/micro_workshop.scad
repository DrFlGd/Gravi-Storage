// GraviTrax MICRO workshop | OpenSCAD 2021.01+ | millimetres
// Case geometry from the user-supplied RuggedBoxV1.scad, embedded below.
// One-kit stack: kit_* outputs. Hexagonal modules that stack, latch together and hold whole sets.
// Gridfinity bins, open bins and the rugged case: choose the model, then the layout. All three use
// the kit's interiors and its fit settings: kit_gap, kit_head, lane_slack, block_gap, block_height
// and parts_depth.
// Rugged case: holders are built into the body unless include_insert is on.
// Keep layout, include_insert, built_in_holders and case_handle_on identical for all case exports.
// F5: preview the assembly. F6, File > Export > STL: export individual parts.
// Print one body, one lid and one latch per front station (count in console).
// The case uses M3 x 25 screws as rear hinge pins, latch pivots, latch strikers and handle pivots.
// Print case_seal in TPU for gasket mode.
// Measure toy envelopes and stack pitch before printing a complete case.

/* [Output] */
model="kit_view"; // [kit_view:One-kit stack - assembly preview,kit_base:One-kit stack - baseplate module,kit_lanes:One-kit stack - tracks tray,kit_blocks:One-kit stack - blocks tray,kit_parts:One-kit stack - parts and marbles tray,kit_sorted:One-kit stack - small plates tray sorted by shape,kit_lid:One-kit stack - lid and build table,kit_latch:One-kit stack - latch,kit_test:One-kit stack - joint and lane test slice,kit_plate_test:One-kit stack - baseplate outline test,case_view:Rugged case - assembly preview,case_body:Rugged case - body,case_lid:Rugged case - lid,case_latch:Rugged case - latch,case_handle:Rugged case - handle,case_seal:Rugged case - TPU seal,case_insert:Rugged case - removable insert,gridfinity:Gridfinity bin,bin:Open bin,tile_gauge:Fit gauge - one tile]
// Contents of the Gridfinity bin, open bin or rugged case.
layout="tiles"; // [tiles:One-unit tiles,plates:Honeycomb baseplates,blocks:Tall blocks standing up,parts:Small plates marbles and parts,sorted:Small plates sorted by shape,loose:Loose pieces]

/* [Gridfinity bin] */
// Footprint in 42 mm units. Zero picks the smallest that fits the layout. Larger bins are filled
// with as many lanes, tiles or block cells as fit. The console lists the result.
grid_x=0; // [0:8]
grid_y=0; // [0:8]

/* [One-kit stack - fit settings also used by the bins and case] */
// Footprint of the whole kit. Every module and the lid must use the same shape.
kit_shape="hex"; // [hex:Hexagonal,rect:Rectangular - more capacity]
// Build table holds a baseplate on top of the lid. Flat is a plain, smooth top.
kit_lid_top="table"; // [table:Build table,flat:Plain flat]
// Number of each tray in the assembly preview and latch count. The baseplate module holds "plates".
kit_lane_trays=3; // [0:8]
kit_block_trays=1; // [0:4]
kit_parts_tray=true;
// Small plates tray with a pocket for 7-hex plates and rows for 3-hex and 2-hex plates.
kit_sorted_tray=false;
// Gap between modules in the preview. Zero shows the stack closed and latched.
kit_explode=45; // [0:5:80]
// Example pieces in the kit and rugged case previews.
kit_contents=true;
kit_labels=true;
// Total end play in a full lane of tiles, between the stops.
lane_slack=1.0; // [0.5:0.5:5]
// Space between the latch hook and its bolt. Lower gives a firmer snap. 0.12 was too loose in a
// test print, because the latch also has 0.2 of play on its pivot bolt.
latch_fit=-0.18; // [-0.3:0.02:0.4]
// Clearance on each side of a tile lying in the lanes. 0.4 had too much play in a test print.
kit_gap=0.15; // [0:0.05:0.8]
// Space above the lying tiles when the tray above is closed.
kit_head=0.2; // [0:0.1:1]
// Clearance on each side of an upright block in its cell.
block_gap=0.4; // [0.1:0.1:0.8]
// Tallest upright block, including the stud on top.
block_height=23;
// Inside depth of the parts and sorted trays, and of the marble pocket. Gridfinity rounds it to 7 mm units.
parts_depth=36; // [20:1:60]
marble_depth=14; // [8:1:30]
// Estimate: length each small plate adds to a stack. Only used for the capacities in the console.
small_plate_pitch=6; // [3:0.5:12]

/* [Rugged case] */
// On: the organizer is a separate lift-out print. Off: the holders are part of the case body.
include_insert=false;
// Only used when include_insert is off. Turn off as well for a completely empty shell.
built_in_holders=true;
// Lid angle in the assembly preview. Set to zero to inspect the closed case.
opening=105; // [0:1:110]
// Handle on the front, between the latches. Narrow cases have no room for it and leave it out.
case_handle_on=true;
// Clearance around a removable insert, in addition to the curved-floor allowance.
case_gap=0.6; // [0.2:0.1:3]
// Use manual to set clear wall-to-wall X/Y and combined inside height.
case_size="auto"; // [auto,manual]
custom_cavity=[110,80,40];
// Largest share of the inside height that goes below the seam. Each half keeps room for its latch mount.
bottom_fraction=0.55; // [0.3:0.05:0.7]
use_gasket=false;
/* [One-unit pieces - stack face to face, then lay stack on its side] */
// Width of one tile lying flat, and whether that was taken between opposite flat sides or corners.
tile_across = 20;
tile_across_is = "flats"; // [flats:Between flat sides,corners:Between corners]
// Thickness along the stack axis, including any projecting connector.
tile_thickness = 10;
// Add a second tile to a stack and measure the increase in length.
tile_stack_pitch = 10;
// Open bin and rugged case size. The kit and Gridfinity bins fit as many as they can.
tiles_per_lane = 7; // [1:40]
lanes = 3; // [1:12]

/* [Honeycomb baseplates - stack flat] */
// 37-hex plate, rows of 4-5-6-7-6-5-4. Measure along the seven-hex row.
// Zero works it out from the tile: seven tile widths.
plate_across = 0;
// Full height of first plate and added height of each nested plate.
plate_height = 8;
plate_stack_pitch = 6;
plates = 4; // [1:30]
// Thumb opening width along X. Two ledges lift the bottom plate above the floor.
thumb_width = 28;
// Height of those two ledges. Raise it for more fingertip room under the last plate.
plate_lift = 3; // [2:0.5:12]
// Rectangular plate holders: wells for marbles and small parts in the four corners.
corner_wells = true;
corner_depth = 20; // [8:1:40]

/* [Tall blocks - open bin and rugged case size] */
// Cells per row, and rows. Leave about a third of the cells empty for fingers.
block_columns = 6; // [1:12]
block_rows = 5; // [1:12]

/* [Loose pieces - tracks, special pieces or marbles] */
// Clear envelope per rectangular compartment. Increase length for long parts.
pocket_length = 65;
pocket_width = 32;
pocket_depth = 24;
pockets = 2; // [1:10]

/* [Open bin and case insert walls] */
wall = 1.8; // [1.2:0.2:4]
floor_mm = 2; // [1.2:0.2:4]
/* [Hidden] */
// Tile on its side, resting on a flat: height is flat to flat, width is corner to corner.
tile_height=tile_across_is=="flats"?tile_across:tile_across*sqrt(3)/2;
tile_width=tile_height*2/sqrt(3);
plate_x=plate_across>0?plate_across:7*tile_height;
plate_y=plate_x*(3*sqrt(3)/2+1/sqrt(3))/3.5;
$fn=32;
e=0.015;
mode=model=="tile_gauge"?"tiles":layout;
nr=model=="tile_gauge"?1:lanes;
nt=model=="tile_gauge"?1:tiles_per_lane;
ph=plate_height+(plates-1)*plate_stack_pitch;
plate_head=0.7;                                           // space above the plate stack
assert(min(tile_across,tile_width,tile_height,tile_thickness,tile_stack_pitch,plate_x,plate_y,plate_height,plate_stack_pitch,pocket_length,pocket_width,pocket_depth,thumb_width,plate_lift,wall,floor_mm)>0);
for(n=[lanes,tiles_per_lane,plates,pockets,block_columns,block_rows]) assert(n>=1 && floor(n)==n);

module rr(w,d,r) {
    radius=min(r,w/2-0.01,d/2-0.01);
    offset(r=radius) square([w-2*radius,d-2*radius],center=true);
}
module slab(w,d,r,h) { linear_extrude(h) rr(w,d,r); }
module shell(w,d,h,t,r) {
    difference(){
        slab(w,d,r,h);
        translate([0,0,-e]) slab(w-2*t,d-2*t,max(0.15,r-t),h+2*e);
    }
}
// Open-top finger slot, extending in Y through both side walls.
// The default is a round bottom; a smaller corner gives a wide flat bottom.
module slot(width,bottom,top,span,corner=0) {
    rad=corner>0?min(corner,width/2):width/2;
    translate([0,0,bottom+rad]) rotate([90,0,0])
        linear_extrude(span,center=true) union(){
            hull() for(s=[-1,1]) translate([s*(width/2-rad),0]) circle(r=rad);
            translate([-width/2,0]) square([width,max(1,top-bottom)]);
        }
}
module band(w1,d1,r1,w2,d2,r2,z1,z2){
    hull(){
        translate([0,0,z1]) slab(w1,d1,r1,e);
        translate([0,0,z2-e]) slab(w2,d2,r2,e);
    }
}
module foot(){
    band(35.6,35.6,0.8,37.2,37.2,1.6,0,0.8);
    translate([0,0,0.8-e]) slab(37.2,37.2,1.6,1.8+2*e);
    band(37.2,37.2,1.6,41.5,41.5,3.75,2.6,4.75);
}
module lip_void(){
    // 36.3 / 37.7 mm pocket stations per 1x1. Trim the sharp tip by 0.6 mm.
    band(gw-5.2,gl-5.2,1.15,gw-3.8,gl-3.8,1.85,-e,0.7);
    translate([0,0,0.7-e]) slab(gw-3.8,gl-3.8,1.85,1.8+2*e);
    band(gw-3.8,gl-3.8,1.85,gw,gl,3.75,2.5,4.4);
}
module block(x,y,z,w,d,h){
    translate([x-w/2,y-d/2,z]) cube([w,d,h]);
}
// Extrude a Y,Z cross-section along X, centered on x=0.
module profile(length,points){
    rotate([90,0,90]) linear_extrude(length,center=true) polygon(points);
}
// Hexagon around the honeycomb plate, with its two points cut off at plate_x.
module plate_outline(g) intersection(){
    square([plate_x+2*g,plate_y+2*g],center=true);
    scale([plate_x/140,plate_y/127.02]) circle(r=73.333+g/cos(30),$fn=6);
}
// Four corner wells in a w x d rectangle around a plate, with 2.4 mm of wall beside the plate
// pocket. band keeps the two ends clear for finger wells. Bottom edges are sloped for scooping.
module corner_well2d(w,d,sx,sy,oy,band,inset=0,xi=37) offset(r=3) offset(delta=-3-inset) difference(){
    translate([sx>0?xi:-w/2,sy>0?band:-d/2]) square([w/2-xi,d/2-band]);
    translate([0,oy]) plate_outline(plate_head+2.4);
}
module corner_well_cut(w,d,top,oy=0,band=1.2,xi=37) if(corner_wells) for(x=[-1,1],y=[-1,1]) hull(){
    bottom=max(0,top-corner_depth);
    translate([0,0,bottom]) linear_extrude(e) corner_well2d(w,d,x,y,oy,band,4,xi);
    translate([0,0,bottom+4]) linear_extrude(99) corner_well2d(w,d,x,y,oy,band,0,xi);
}
module loose_rows(w,d,h){
    for(i=[1:1:max(1,pockets-1)]) if(i<pockets)
        block(0,-d/2+i*(d+wall)/pockets-wall/2,-e,w,wall,h);
    // Continuous scoop at the back of each well for sliding out small parts.
    pitch=(d+wall)/pockets;
    r=min(8,h/2,pitch/3);
    for(i=[1:pockets]) translate([0,-d/2+i*pitch-wall,0])
        profile(w,[[-r,-e],[e,-e],[e,r],[0,r],for(a=[0:-10:-90]) [-r+r*cos(a),r+r*sin(a)]]);
}
// ---- Interiors shared by the Gridfinity bins, open bins and rugged case, taken from the kit trays ----
// They fill a g_iw x g_id area. Gridfinity rounds that up to whole units. The open bin and the case
// are made to size.
g_grid_on=model=="gridfinity";
g_wall=2.7;                                               // shell thickness, up to the lip
g_p=plate_x/7;                                            // hex pitch of the plates
g_lane=tile_width+2*kit_gap;
g_cell=tile_height+2*block_gap;                           // block cell, across flats
g_fx=3*g_p+1.6; g_fy=g_p*(sqrt(3)+2/sqrt(3))+1.6;         // pocket for the 7-hex plates
g_cp=g_cell+1.2;                                          // block cells, centre to centre
// Small plates standing on edge in rows. The bent 3-hex plate is an arch on two flat feet, the
// 2-hex plate rests on two corners. The floor of each row follows that outline.
s_gap=0.4;
s_w3=g_p*sqrt(3)+tile_width+2*s_gap; s_h3=tile_height+g_p/2;
s_w2=g_p+tile_height+2*s_gap;        s_h2=tile_width;
function s_hexes(n)=n==3?[[-g_p*sqrt(3)/2,tile_height/2],[0,tile_height/2+g_p/2],[g_p*sqrt(3)/2,tile_height/2]]:
    [[-g_p/2,tile_width/2],[g_p/2,tile_width/2]];
module s_outline(n,g) offset(delta=g) for(c=s_hexes(n)) translate(c) rotate(n==3?0:30) circle(r=tile_width/2+e,$fn=6);
// Row for n-hex plates between two X stations, centred on Y, open at the top.
module s_row(n,x0,x1,z,c=0) translate([x0,0,z]) rotate([90,0,90]) linear_extrude(x1-x0) translate([0,s_gap])
    for(h=s_hexes(n)) hull() for(up=[0,99]) translate([h[0],h[1]+up]) rotate(n==3?0:30)
        offset(delta=s_gap+c) circle(r=tile_width/2,$fn=6);
function s_count(l)=floor(l/small_plate_pitch);
g_need=mode=="tiles"?[k_run(nt),nr*g_lane]:
       mode=="plates"?[plate_x+1.6,plate_y+1.6+24]:       // 12 mm of finger room front and back
       mode=="blocks"?(g_grid_on?[g_cell,2*g_cell/sqrt(3)]:
           [g_cell+(block_columns-1+(block_rows>1?0.5:0))*g_cp,2*g_cell/sqrt(3)+(block_rows-1)*g_cp*sqrt(3)/2]):
       mode=="parts"?[g_fx+3.2+40,g_fy+3.2+40]:
       mode=="sorted"?[g_fx+15.9+1.6+s_w2,g_fy+1.6+s_w3]:[pocket_length,pockets*pocket_width+(pockets-1)*wall];
g_depth=mode=="tiles"?tile_height+kit_head:mode=="plates"?plate_lift+ph+plate_head:
        mode=="blocks"?block_height+0.6:mode=="parts"||mode=="sorted"?parts_depth:pocket_depth;
// ---- Rugged case sizes ----
// The case is sized for one selected layout. Built-in holders fill the shell out to its walls and
// down to its floor, so they need no extra room. An insert needs clearance at the straight sides and
// at the curved floor. The source leaves a 0.01 mm step above the central floor.
in_case=len(model)>4 && model[0]=="c" && model!="case_insert";
holders=built_in_holders && !include_insert;
floor_seat=0.01;
margin=holders?0:case_gap*(include_insert?1:0)+1.5;
c_depth=(include_insert?floor_mm+floor_seat:0)+g_depth;   // height of the contents, with headroom
min_half=13;                                              // for the latch mounts
required=[for(i=[0,1]) max([29,20][i],g_need[i]+(include_insert?2*wall:0)+2*margin)];
c_auto=[required[0],required[1],max(2*min_half,c_depth)];
cavity=case_size=="manual"?custom_cavity:c_auto;
c_bh=min(cavity[2]-min_half,max(min_half,min(cavity[2]*bottom_fraction,c_depth*0.7)));
c_th=cavity[2]-c_bh;
c_w=cavity[0]+6; c_l=cavity[1]+6;
numberOfHinges=c_w>=70?2:1; numberOfLatches=numberOfHinges;
// Handle mounts sit between the latches, which move outward to make room for them.
c_lug=c_w*0.36-26;
c_handle=case_handle_on && c_lug>=24;
c_station=numberOfHinges==1?0:c_handle?c_w*0.36:(c_w-50)/6+17.5;     // hinges and latches, out from the middle
function c_off(at)=(c_w-50)/3+12.5-c_w/2+at;
// ---- Interior sizes ----
g_auto=mode=="blocks"?[3,3]:[for(v=g_need) ceil((v+2*g_wall+0.5)/42)];
gx=grid_x>0?grid_x:g_auto[0]; gy=grid_y>0?grid_y:g_auto[1];
gw=gx*42-0.5; gl=gy*42-0.5;
g_iw=g_grid_on?gw-2*g_wall:in_case&&holders?cavity[0]:g_need[0];   // inside
g_id=g_grid_on?gl-2*g_wall:in_case&&holders?cavity[1]:g_need[1];
gz=7*max(2,mode=="parts"||mode=="sorted"?round((7+g_depth)/7):ceil((7+g_depth)/7));
g_n=floor((g_iw-k_run(1)+0.001)/tile_stack_pitch)+1;      // tiles per lane
g_rows=floor((g_id+0.001)/g_lane);
g_brows=floor((g_id-2*g_cell/sqrt(3)+0.001)/(g_cp*sqrt(3)/2))+1;
function g_bcols(j)=floor((g_iw-g_cell-(j%2)*g_cp/2+0.001)/g_cp)+1;
// Block cells in staggered rows, centred as a group.
g_bw=max([for(j=[0:max(0,g_brows-1)]) g_cell+(j%2)*g_cp/2+(g_bcols(j)-1)*g_cp]);
g_bd=2*g_cell/sqrt(3)+(g_brows-1)*g_cp*sqrt(3)/2;
g_grid=[for(j=[0:1:g_brows-1],i=[0:1:g_bcols(j)-1])
    [-g_bw/2+g_cell/2+(j%2)*g_cp/2+i*g_cp,-g_bd/2+g_cell/sqrt(3)+j*g_cp*sqrt(3)/2]];
module g_fill(z) block(0,0,-e,g_iw+2*e,g_id+2*e,z+e);
module g_tiles(top){
    pitch=g_id/g_rows; q=tile_width/4; m=pitch/2-kit_gap;
    rh=tile_height*0.38; s=m-q-q*rh/(tile_height/2);
    difference(){
        union(){
            // Low ridges with sloping sides carry the lower faces of the tiles, as in the kit.
            // They widen with the lane pitch, so tiles can't slide sideways.
            intersection(){
                g_fill(top);
                for(i=[0:g_rows]) translate([0,-g_id/2+i*pitch,0])
                    profile(g_iw+2*e,[[-(m-q),-1],[m-q,-1],[m-q,0],[s,rh],[-s,rh],[-(m-q),0]]);
            }
            // End stops take up the length where another tile would not fit. Wide ones end below
            // the tile tops, so a fingertip can tip the end tile up.
            spare=(g_iw-k_run(g_n))/2;
            if(spare>0.05) for(x=[-1,1]) block(x*(g_iw/2-spare/2+e),0,-e,spare+2*e,g_id+2*e,(spare>1.2?tile_height*0.6:top)+e);
        }
        slot(min(thumb_width,g_iw*0.6),0.7,99,2*g_id);
    }
}
// c widens the pockets for the copy inside the case lid, which swings over the plates.
// rim is the height that the small wells are measured down from: the seam in a case, else the top.
module g_plates(top,c=0,rim=undef){
    y0=plate_y/2-10; xi=thumb_width/2+2.4;
    difference(){
        g_fill(top);
        translate([0,0,-2]) linear_extrude(99) k_comb(g_p,3,0.8+c);
        // Finger wells in front of and behind the plates, inside the bin walls.
        for(s=[0,1]) mirror([0,s,0]) translate([-thumb_width/2,y0,-2]) linear_extrude(99)
            offset(r=4) offset(delta=-4) square([thumb_width,g_id]);
        corner_well_cut(g_iw,g_id,rim==undef?top:rim,0,1.2,xi);
    }
    for(s=[-1,1]) block(s*g_p*1.75,0,-e,5,6.2*g_p,plate_lift+e);
}
module g_blocks() difference(){
    g_fill(7);
    for(c=g_grid) translate([each c,-1]) rotate(30) cylinder(d=g_cell/cos(30),h=20,$fn=6);
}
// Pocket between two corners, with sloped lower edges for scooping.
module g_pocket(a,b,z,inset) hull(){
    translate([0,0,z]) linear_extrude(e) offset(r=3) offset(delta=-3-inset) translate(a) square(b-a);
    translate([0,0,z+max(inset,e)]) linear_extrude(99) offset(r=3) offset(delta=-3) translate(a) square(b-a);
}
module g_parts(top,c=0,rim=undef){
    rt=rim==undef?top:rim;
    t=1.6; hw=g_iw/2; hd=g_id/2;
    fx=-hw+g_fx/2+t; fy=hd-g_fy/2-t; y1=fy-g_fy/2-t;      // 7-hex plates at the back left
    x1=fx+g_fx/2+t; ym=(y1+t+hd)/2;
    difference(){
        g_fill(top);
        g_pocket([-hw,-hd],[hw,y1],-1,0);                  // long front well
        translate([fx,fy,-1]) linear_extrude(99) k_comb(g_p,1,0.8+c);
        translate([fx,y1+4,-1]) linear_extrude(99) offset(r=4) square([thumb_width-8,16],center=true);
        g_pocket([x1,y1+t],[hw,ym-t/2],max(0,rt-marble_depth),4);   // marbles
        g_pocket([x1,ym+t/2],[hw,hd],0,4);                           // small parts
    }
}
// Small plates sorted by shape: 7-hex pocket at the back left, 2-hex rows on the right, 3-hex row in
// front. Spare depth becomes an open well at the front.
s_t=1.6;
s_extra=g_id-(g_fy+s_t+s_w3); s_yb=-g_id/2+(s_extra>20?s_extra:0);
s_xr=g_iw/2-s_w2-s_t;                                     // right end of the 3-hex row and finger well
module g_sorted(top,c=0,rim=undef){
    hw=g_iw/2; hd=g_id/2; fx=-hw+g_fx/2; fy=hd-g_fy/2;
    z3=rim==undef?max(0.05,top-s_h3-1):0.05; z2=rim==undef?max(0.05,top-s_h2-1):0.05;
    difference(){
        g_fill(top);
        translate([fx,fy,-1]) linear_extrude(99) k_comb(g_p,1,0.8+c);
        // Finger well beside the 7-hex plates, with a wide opening so that no thin edges are left.
        g_pocket([fx+g_fx/2+2-c,hd-g_fy-c],[s_xr+c,hd],-1,0);
        translate([fx+g_fx/2,fy,-1]) linear_extrude(99) square([10,18+2*c],center=true);
        translate([0,s_yb+s_w3/2,0]) s_row(3,-hw-1,s_xr+c,z3,c);
        for(y=[[s_yb-c,s_yb+s_w3+c],[hd-g_fy-c,hd+1]]) translate([hw-s_w2/2,0,0]) rotate(90) s_row(2,y[0],y[1],z2,c);
        if(s_extra>20) g_pocket([-hw,-hd],[hw,s_yb-s_t],0,4);
    }
}
// lid=true is the part that continues into the case lid.
module interior(top,lid=false,rim=undef){
    if(mode=="tiles" && !lid) g_tiles(top);
    if(mode=="plates") g_plates(top,lid?0.4:0,rim);
    if(mode=="blocks" && !lid) g_blocks();
    if(mode=="parts") g_parts(top,lid?0.4:0,rim);
    if(mode=="sorted") g_sorted(top,lid?0.4:0,rim);
    if(mode=="loose") { if(lid) lid_dividers(top); else loose_rows(g_iw,g_id,top); }
}
module g_check(){
    assert(grid_x>=0 && grid_y>=0 && floor(gx)==gx && floor(gy)==gy);
    assert(mode=="tiles"?g_n>=1&&g_rows>=1:mode=="loose"||(g_iw>=g_need[0]&&g_id>=g_need[1]),
        str("Bin too small for this layout. Use at least grid_x, grid_y = ",[for(v=g_need) ceil((v+2*g_wall+0.5)/42)]));
    echo("Grid XY, height units",gx,gy,gz/7);
    echo("Bin outside mm, without the stacking lip",gw,gl,gz);
    interior_echo();
}
module interior_echo(){
    if(mode=="tiles") echo("Tiles per lane, lanes, total",g_n,g_rows,g_n*g_rows);
    if(mode=="blocks") echo("Block cells, and blocks with a third left empty for fingers",len(g_grid),len(g_grid)-floor(len(g_grid)/3));
    if(mode=="sorted") echo("Estimated 7-hex, 3-hex and 2-hex plates",s_flowers(g_depth),s_count(s_xr+g_iw/2),s_count(s_w3)+s_count(g_fy));
}
function s_flowers(depth)=floor((depth-plate_height)/small_plate_pitch)+1;
// The open bin is lower than the tiles and blocks, so they can be gripped above its walls.
bin_h=mode=="tiles"?tile_height*0.64:mode=="blocks"?block_height*0.64:g_depth;
module organizer(grid=false){
    if(grid) g_check(); else { interior_echo(); echo("Bin outside mm",g_need[0]+2*wall,g_need[1]+2*wall,floor_mm+bin_h); }
    t=grid?g_wall:wall; z=grid?7:floor_mm;
    w=grid?gw:g_iw+2*t; d=grid?gl:g_id+2*t;
    h=grid?gz-7:bin_h;
    // Keep features just below the lip so a stacked bin seats on the lip.
    top=grid?h-0.5:h;
    union(){
        if(grid) for(i=[0:gx-1],j=[0:gy-1])
            translate([(i-(gx-1)/2)*42,(j-(gy-1)/2)*42,0]) foot();
        translate([0,0,grid?4.75-e:0]) slab(w,d,grid?3.75:t+0.2,grid?2.25+e:z);
        translate([0,0,z]) {
            difference(){
                union(){
                    translate([0,0,-e]) shell(w,d,h+e,t,grid?3.75:t+0.2);
                    if(grid) translate([0,0,h-e]) difference(){
                        slab(w,d,3.75,3.8+e);
                        lip_void();
                    }
                }
                if(mode=="tiles") slot(min(thumb_width,g_iw*0.6),0.7,h+6,d+2);
            }
            interior(top);
        }
    }
}

// ---- Rugged case ----
module c_center() translate([-c_w/2,-c_l/2,0]) children();
module c_box(z0,z1,g) translate([0,0,z0]) linear_extrude(z1-z0) square([cavity[0]+2*g,cavity[1]+2*g],center=true);
module c_space(z0,z1) translate([0,0,z0]) linear_extrude(z1-z0) rr(cavity[0],cavity[1],1);
// Trims the rim and wall face where the other half's knuckles swing past, never the knuckles.
module c_relief(q) intersection(){
    for(m=numberOfHinges==1?[0]:[-1,1]) translate([m*c_station+q[0],c_l/2+rimWidthMm+hingeRadiusMm+openingTolerance,openingTolerance/2])
        rotate([0,90,0]) cylinder(r=5,h=q[1]-q[0],$fn=64);
    translate([-c_w,c_l/2-2.2,-50]) cube([2*c_w,2.2+rimWidthMm+0.05,100]);
}
module c_seal_groove() if(boxSealType==2) BoxGasketSealExtrude(gasketSlotWidth,gasketSlotDepth,-(gasketSlotDepth/2)+.01);
    else BoxCircularSealExtrude(boxCircularSealRadius,0.3*boxCircularSealRadius);
// Centred, with the seam at z=0. Holders are carved out of a solid fill, ending 0.2 below the seam.
module case_bottom() difference(){
    union(){
        c_center(){
            BoxBottom();
            if(c_handle) difference(){
                LatchMount(latchSupportTotalWidth,latchSupportWidth,latchScrewPositionPct,boxBottomHeightZMm,latchSupportRadius,latchToloerance,c_off(c_lug));
                translate([-10,-50,-boxBottomHeightZMm-100]) cube([c_w+20,c_l+100,100]);
                translate([3,3,-c_bh]) cube([cavity[0],cavity[1],c_bh+1]);
            }
        }
        if(holders) c_box(-c_bh-1,-0.2,0.5);
    }
    if(holders) difference(){ c_space(-c_bh,5); translate([0,0,-c_bh]) interior(cavity[2],false,c_bh-0.2); }
    c_relief([-6.6,6.6]);
    // The handle mounts cross the seal groove, so cut it again.
    if(c_handle) c_center() c_seal_groove();
}
// In the lid, pockets and dividers continue, starting 0.3 above the seam. Any height left over above
// the contents is filled, so tiles, plates and blocks can't lift out of place when the case is carried.
c_pad=mode!="loose" && mode!="parts" && mode!="sorted" && (holders || include_insert);
module case_top() difference(){
    union(){ c_center() BoxTop(); if(holders || c_pad) c_box(0.3,c_th+1,0.5); }
    if(holders || c_pad) difference(){
        c_space(-1,c_th+openingTolerance);
        translate([0,0,-c_bh]){
            if(holders) intersection(){ interior(cavity[2]+1,true,c_bh-0.2); c_box(c_bh+0.3,cavity[2]+2,2); }
            if(c_pad && cavity[2]-c_depth>0.05) c_box(max(c_depth,c_bh+0.3)+openingTolerance,cavity[2]+2,2);
        }
    }
    for(q=[[-12.8,-6.1],[6.1,12.8]]) c_relief(q);
}
// Slightly thinner on the hinge side, so they swing clear of tall parts behind them.
module lid_dividers(h){
    t=max(1.2,wall-0.6);
    for(i=[1:1:max(1,pockets-1)]) if(i<pockets)
        block(0,-g_id/2+i*(g_id+wall)/pockets-wall+t/2,0,g_iw+2*e,t,h);
}
// Printed flat. The bolt axis is at y=0, 4 mm above the bed.
c_grip=42;
module case_handle(){
    x=c_lug; w=16.2;
    difference(){
        union(){
            for(m=[-1,1]) translate([m*x,0,0]){
                translate([-w/2,0,4]) rotate([0,90,0]) rotate(22.5) cylinder(r=4/cos(22.5),h=w,$fn=8);
                translate([-w/2,0,0]) cube([w,c_grip,8]);
            }
            hull() for(z=[[0,7],[1.5,8.5],[10,8.5],[12,6]]) translate([0,c_grip,z[0]]) linear_extrude(e)
                offset(r=4) square([2*x+w-8,2*z[1]-8],center=true);
        }
        for(m=[-1,1]) translate([m*x-w,0,4]) rotate([0,90,0]) cylinder(r=latchScrewLargeRadiusMm,h=2*w);
    }
}
// Example contents for the preview only, on a floor at z=0.
module case_contents(){
    if(mode=="tiles") for(r=[0:g_rows-1],j=[0:g_n-1]) color(j%3>0?"#f4f4f1":k_col(j+r))
        translate([-k_run(g_n)/2+lane_slack/2+j*tile_stack_pitch,(r-(g_rows-1)/2)*g_id/g_rows,tile_height/2+0.1]) k_piece(tile_stack_pitch-0.3);
    if(mode=="plates") for(j=[0:plates-1]) translate([0,0,plate_lift+0.1+j*plate_stack_pitch])
        k_plate_demo(g_p,3,plate_height-3,["#e5484d","#34495e","#f0883e","#222222"][j%4]);
    if(mode=="blocks") for(i=[0:len(g_grid)-1]) if(i%3!=1) translate([each g_grid[i],0.1]) rotate(30)
        color(k_col(i)){ cylinder(d=tile_height/cos(30)-0.1,h=block_height-3,$fn=6); cylinder(d=9,h=block_height-0.2,$fn=6); }
    if(mode=="parts") for(j=[0:1]) translate([-g_iw/2+g_fx/2+1.6,g_id/2-g_fy/2-1.6,0.1+j*6])
        k_plate_demo(g_p,1,5.5,["#8d6e63","#f3d9cf"][j]);
}
module case_model(){
    assert(case_gap>=0 && bottom_fraction>0 && bottom_fraction<1);
    assert(cavity[0]>=c_auto[0] && cavity[1]>=c_auto[1] && cavity[2]>=c_auto[2],
           str("Increase manual cavity to at least ",c_auto," mm or use auto."));
    assert(model!="case_insert" || include_insert,"Enable include_insert for an insert and its matching case.");
    assert(model!="case_seal" || use_gasket,"Enable use_gasket for the seal and its matching body.");
    assert(model!="case_handle" || c_handle,"This case has no handle: turn on case_handle_on, or make the case at least 133 mm wide inside.");
    echo("Inside XYZ mm",cavity);
    echo("Case outside mm: width, depth over hinges and latches, closed height",
        [c_w+2*rimWidthMm,c_l+2*rimWidthMm+2*hingeRadiusMm+2*latchSupportRadius+openingTolerance,boxBottomHeightZMm+boxTopHeightZMm+openingTolerance]);
    if(holders) interior_echo();
    echo("Print: 1 body, 1 lid, latches, handles",numberOfLatches,c_handle?1:0);
    echo("M3 screws, 25 mm",numberOfHinges+2*numberOfLatches+(c_handle?2:0));
    c_front=-c_l/2-rimWidthMm-latchSupportRadius;
    hinge_axis=[0,c_l/2+rimWidthMm+hingeRadiusMm+openingTolerance,openingTolerance/2];
    latch_axis=[0,c_front,openingTolerance+boxTopHeightZMm*latchScrewPositionPct/100];
    if(model=="case_insert") organizer();
    else if(model=="case_body") translate([0,0,boxBottomHeightZMm]) case_bottom();
    else if(model=="case_lid") translate([0,0,boxTopHeightZMm+openingTolerance]) rotate([180,0,0]) case_top();
    else if(model=="case_handle") case_handle();
    else if(model=="case_latch")
        linear_extrude(latchSupportTotalWidth-2*latchSupportWidth-2*latchToloerance)
            StandardLatch2D(latchScrewPositionPct, latchSupportRadius);
    else if(model=="case_seal")
        c_center() BoxGasketSealExtrude(gasketSlotWidth-2*gasketTolerance,
            gasketSlotDepth+additionalGasketHeight,(gasketSlotDepth+additionalGasketHeight)/2);
    else if(model=="case_view"){
        // Drawn solid even in the quick preview, which cannot handle this many cuts.
        color("#4f8496") render(convexity=10) case_bottom();
        if(include_insert) color("#e3b05e") translate([0,0,-c_bh+floor_seat]) render(convexity=10) organizer();
        if(kit_contents && (holders || include_insert)) translate([0,0,-c_bh+(include_insert?floor_seat+floor_mm:0)]) case_contents();
        translate(hinge_axis) rotate([-opening,0,0]) translate(-hinge_axis){
            color("#3f6b7a") render(convexity=10) case_top();
            color("#e78351") translate(latch_axis) rotate([opening>0?-65:0,0,0]) translate(-latch_axis) c_center()
                StandardLatch(latchSupportTotalWidth,latchSupportWidth,latchScrewPositionPct,latchSupportRadius,latchToloerance);
        }
        if(c_handle) color("#e78351") translate([0,c_front,-boxBottomHeightZMm*latchScrewPositionPct/100])
            rotate([150,0,0]) translate([0,0,-4]) case_handle();
    }
    else assert(false,"Unknown model");
}
// ---------------- One-kit stack: hexagonal modules that lock together ----------------
// Every module has the same tapered foot and rim, so any order and any number stack.
// Interior apothem: six lanes of tiles lying on a flat, or the 37-hex plate, or the block grid.
k_floor=2; k_wall=3; k_seat=2.2; k_rib=1.2;
k_pitch=plate_x/7;                                // baseplate rows are 4-5-6-7-6-5-4 hexes
k_cell=tile_height+2*block_gap+0.2;                 // block cell, across flats
k_cp=k_cell+k_rib;
k_plate_ap=3*k_pitch*sqrt(3)/2+k_pitch/sqrt(3)+0.8;
k_grid_ap=3*k_cp*sqrt(3)/2+k_cell/sqrt(3)+0.4;
k_in=max(3*(tile_width+2*max(kit_gap,0.4)),k_plate_ap+4,k_grid_ap);   // outside size stays put when lanes are tuned
k_out=k_in+k_wall;
// Rectangular kit: same depth and latches. Its width takes the plate with finger room at both
// ends, then grows to a whole number of tiles, so the lanes run from wall to wall.
k_rect=kit_shape=="rect";
function k_run(n)=tile_thickness+(n-1)*tile_stack_pitch+lane_slack;
k_rspare=max(lane_slack,3);
k_rn=ceil((plate_x+21.6-k_rspare-tile_thickness)/tile_stack_pitch)+1;
k_wx=max(plate_x+21.6,k_run(k_rn)-lane_slack+k_rspare);       // inside width
k_ox=k_rect?k_wx/2+k_wall:(k_out-6)/cos(30)+6;    // half the outside width
k_lane=2*k_in/6;
// Latch station, one on each of two opposite sides, with two M3 x 25 screws as on the RuggedBox.
// Both screws thread into the cheeks. The latch turns freely on the upper module's screw and
// snaps over the strike screw of the module below.
// u is measured outward from the wall. The pivot sits directly above the strike when stacked.
k_bw=25; k_cw=17; k_ear=3.4; k_strike=1.5;        // strike is the M3 screw radius
k_pu=3.9; k_pz=6; k_sz=6.4;                       // pivot out and up; strike below the rim
k_d=k_pz-k_seat+k_sz;                             // pivot to strike, modules closed
function k_h(content)=k_floor+max(content,18.5)+k_seat;       // rim height
kp_need=plate_lift+ph+plate_head;
kh_base=k_h(kp_need); kh_lanes=k_h(tile_height+kit_head); kh_blocks=k_h(block_height+0.6);
kh_parts=k_h(parts_depth); kh_lid=12;
function k_cells(r=3)=[for(a=[-r:r],b=[-r:r]) if(abs(a+b)<=r) [a,b]];
function k_pos(c,p)=[p*(c[0]+c[1]/2),p*c[1]*sqrt(3)/2];
function k_finger(c)=((c[0]-c[1])%3+3)%3==(kit_shape=="rect"?1:0);
// Kit outline whose sides at front and back are ap from the middle.
// Rectangular inside corners are nearly square so the first tile of the outer lanes fits.
module k_hex(ap,r=6) {
    q=1+ap-k_in;
    if(k_rect) offset(r=q) square([k_wx+2*(ap-k_in)-2*q,2*ap-2*q],center=true);
    else offset(r=r) circle(r=(ap-r)/cos(30),$fn=6);
}
module k_layer(z,ap,r=6) translate([0,0,z]) linear_extrude(e) k_hex(ap,r);
module k_comb(p,n,g) offset(delta=g) for(c=k_cells(n)) translate(k_pos(c,p)) rotate(30) circle(r=p/sqrt(3)+e,$fn=6);
module k_rail(l,pts) translate([-l/2,0,0]) rotate([90,0,90]) linear_extrude(l) polygon(pts);
module k_outer(h,name=""){
    lid=h<=kh_lid; top=lid?h:h-k_seat-0.3; bo=k_pu+k_ear;
    difference(){
        union(){
            hull(){ k_layer(0,k_out-3); k_layer(3,k_out); k_layer(h-e,k_out); }
            for(s=[0,180]) rotate(s) translate([0,k_out,0]) {
                // Cheeks start on the print bed, just clear of the module below.
                for(x=[-1,1]) translate([x*(k_bw+k_cw)/4,0,0]) k_rail((k_bw-k_cw)/2,
                    [[0.3,0],[bo-1,0],[bo,1],[bo,top-2],[bo-2,top],[-0.5,top],[-0.5,3.2],[0.3,3.2]]);
            }
        }
        for(s=[0,180],z=lid?[k_pz]:[k_pz,h-k_sz]) rotate(s) translate([-k_bw/2-1,k_out+k_pu,z]) rotate([0,90,0])
            cylinder(r=latchScrewSmallRadiusMm,h=k_bw+2);
        if(kit_labels && name!="") for(s=k_rect?[90,270]:[60,240]) rotate(s) translate([0,-(k_rect?k_ox:k_out)+0.6,h/2])
            rotate([90,0,0]) linear_extrude(2) text(name,size=9,halign="center",valign="center");
    }
}
// Children are the solid features left standing inside the module.
module k_tray(h,name){
    difference(){
        k_outer(h,name);
        hull(){ k_layer(h-k_seat,k_in); k_layer(h,k_out-0.8); k_layer(h+1,k_out-0.8); }
        difference(){
            translate([0,0,k_floor]) linear_extrude(h) k_hex(k_in);
            children();
        }
    }
}
module k_fill(z) translate([0,0,-1]) linear_extrude(z+1) square(4*k_out,center=true);
module k_base(){
    top=kh_base-k_seat-0.4; edge=3.5*k_pitch;
    k_tray(kh_base,"PLATES") union(){
        difference(){
            k_fill(top);
            translate([0,0,-2]) linear_extrude(top+4) k_comb(k_pitch,3,0.8);
            // Finger wells at the two points of the hexagon, open to the floor.
            for(s=[-1,1]) translate([s*(edge+10),0,-2]) linear_extrude(top+4)
                offset(r=4) square([24,thumb_width-8],center=true);
            if(k_rect) translate([0,0,k_floor]) corner_well_cut(k_wx,2*k_in,top-k_floor,0,thumb_width/2+2.4);
        }
        for(s=[-1,1]) block(s*k_pitch*1.75,0,-1,5,6.2*k_pitch,k_floor+plate_lift+1);
    }
}
module k_lanes(){
    q=tile_width/4; m=k_lane/2-kit_gap;
    rh=tile_height*0.38; sh=tile_height*0.6;
    k_tray(kh_lanes,"TRACKS") union(){
        for(i=[-3:3]) translate([0,i*k_lane,k_floor])
            k_rail(3*k_out,[[-(m-q),-1],[m-q,-1],[m-q,0],[m-q-q*rh/(tile_height/2),rh],[-(m-q-q*rh/(tile_height/2)),rh],[-(m-q),0]]);
        // Hexagon: solid stops where the next tile would not fit. They end below the tile tops, so
        // a fingertip can reach over one and tip the end tile up.
        // Rectangle: no stops. The end walls are just thickened, about 1 mm, to take up the play.
        if(k_rect) for(x=[0,1]) mirror([x,0,0]) translate([k_run(k_n(0))/2,-k_out,k_floor-1])
            cube([100,2*k_out,kh_lanes-k_seat-0.3-k_floor+1]);
        else for(l=[0:5],x=[-1,1]) translate([k_x0(l)+(x>0?k_run(k_n(l)):-100),(l-3)*k_lane-e,k_floor-1])
            cube([100,k_lane+2*e,sh+1]);
    }
}
// Block cells: 37 in the hexagon, or as many as fit the rectangle.
k_grid=!k_rect?k_cells():[for(b=[-6:6],a=[-9:9]) let(c=k_pos([a,b],k_cp))
    if(abs(c[0])<=k_wx/2-k_cell/2-0.4 && abs(c[1])<=k_in-k_cell/sqrt(3)-0.4) [a,b]];
module k_blocks(){
    k_tray(kh_blocks,"BLOCKS") difference(){
        k_fill(k_floor+7);
        for(c=k_grid) translate([each k_pos(c,k_cp),-2]) rotate(30) cylinder(d=k_cell/cos(30),h=20,$fn=6);
    }
}
module k_side_pocket(inset){
    offset(r=4) offset(delta=-4-inset) intersection(){ k_hex(k_in); translate([k_pitch*1.5+3,1.8]) square(200); }
}
module k_parts(){
    top=kh_parts-k_seat-0.4;
    k_tray(kh_parts,"PARTS") difference(){
        k_fill(top);
        translate([-200,-400,-2]) cube([400,400,100]);                         // long front well
        translate([0,3+k_pitch*1.443,-2]) linear_extrude(99) k_comb(k_pitch,1,0.8);
        translate([0,2,-2]) linear_extrude(99)            // reach under the 7-hex plates
            offset(r=4) square([thumb_width-8,16],center=true);
        // Right: marbles, shallow and rounded. Left: small parts.
        for(s=[0,1]) mirror([s,0,0]) translate([0,0,s==0?max(k_floor,top-marble_depth):k_floor]) hull(){
            linear_extrude(e) k_side_pocket(5);
            translate([0,0,5]) linear_extrude(99) k_side_pocket(0);
        }
    }
}
// Small plates sorted by shape. Middle band: 7-hex pocket and 3-hex row. Front: 2-hex row.
// Back: small parts, open to the 7-hex pocket for a finger, and marbles.
s_hb=max(g_fy,s_w3)/2;                                    // half depth of the middle band
s_y0=max(0,s_hb+1.6+s_w2-k_in);                           // middle band, moved back to clear the front row
function s_edge(y)=k_rect?k_wx/2:(2*k_in-abs(y))/sqrt(3); // half the inside width at y
s_fx=-(k_rect?k_wx/2-g_fx/2:s_edge(s_y0+k_pitch*2/sqrt(3)+1)-k_pitch/2-tile_height/2-0.8);
s_x3=[s_fx+g_fx/2+1.6,s_edge(s_y0+s_w3/2)-0.3];
s_y2=-(k_in-s_w2/2);
s_x2=k_rect?[-k_wx/2,-k_wx/2+112]:[-s_edge(k_in)+3.6,s_edge(k_in)-3.6];   // clear of the rounded corners
module s_well(a,b,z) translate([0,0,z]) hull(){
    linear_extrude(e) offset(r=3) offset(delta=-7) intersection(){ k_hex(k_in); translate(a) square(b-a); }
    translate([0,0,4]) linear_extrude(99) offset(r=3) offset(delta=-3) intersection(){ k_hex(k_in); translate(a) square(b-a); }
}
module k_sorted(){
    top=kh_parts-k_seat-0.4; yb=s_y0+s_hb+1.6;
    k_tray(kh_parts,"SORTED") difference(){
        k_fill(top);
        translate([s_fx,s_y0,-2]) linear_extrude(99) k_comb(k_pitch,1,0.8);
        translate([s_fx,s_y0+s_hb,-2]) linear_extrude(99) offset(r=4) square([thumb_width-8,16],center=true);
        translate([0,s_y0,0]) s_row(3,s_x3[0],s_x3[1],max(k_floor,top-s_h3-1));
        translate([0,s_y2,0]) s_row(2,s_x2[0],s_x2[1],max(k_floor,top-s_h2-1));
        s_well([-200,yb],[8.4,k_in],k_floor);
        s_well([10,yb],[200,k_in],max(k_floor,top-marble_depth));
        if(k_rect) s_well([s_x2[1]+1.6,-k_in],[200,-k_in+s_w2],k_floor);
    }
}
// The build-table lid takes a baseplate in the honeycomb recess on top. The flat lid is the same
// height with the same latches.
module k_lid() if(kit_lid_top=="flat") k_outer(kh_lid); else difference(){
    k_outer(kh_lid);
    translate([0,0,5]) linear_extrude(99) k_comb(k_pitch,3,0.8);
    // Finger pockets at both ends of the plate, with a 3 mm wall left around the edge.
    translate([0,0,5]) linear_extrude(99) intersection(){
        k_hex(k_in);
        for(s=[-1,1]) translate([s*(3.5*k_pitch+10),0]) offset(r=4) square([24,thumb_width-8],center=true);
    }
    // Rectangular lid: corner dishes to hold loose pieces while building.
    if(k_rect) translate([0,0,kh_lid-corner_depth]) corner_well_dish();
}
module corner_well_dish() if(corner_wells) for(x=[-1,1],y=[-1,1])
    translate([0,0,corner_depth-6]) linear_extrude(99) corner_well2d(k_wx-2,2*k_in-2,x,y,0,thumb_width/2+2.4);
// Latch profile around its pivot: x outward, y up. The end bump snaps in behind the strike screw.
module k_latch2d(){
    ri=k_d+k_strike+latch_fit; ro=ri+2.2; w0=k_strike+0.5;
    rb=ri+0.4; a=acos((rb*rb+k_d*k_d-pow(k_strike+0.9,2))/(2*rb*k_d));   // bump 0.1 clear of the screw
    w1=w0+2.6;
    difference(){
        union(){
            hull(){ circle(k_ear); translate([w0,-3.5]) square([2.6,3.5]); }
            translate([w0,-ri-0.6]) square([2.6,ri-1]);
            intersection(){
                difference(){ circle(ro,$fn=120); circle(ri,$fn=120); }
                polygon([[0,0],[-tan(a+3)*20,-20],[w1,-20],[w1,0]]);
            }
            rotate(-a) translate([0,-rb]) circle(0.8);
            hull(){ translate([w1-1.2,-ri-0.7]) circle(1.2); translate([w1+2.4,-ri-5]) circle(1.2); }
        }
        circle(latchScrewLargeRadiusMm,$fn=48);
    }
}
module k_latch() linear_extrude(k_cw-0.4) k_latch2d();
// Latches in place on a module or lid; a is the swing away from closed.
module k_latches(a=0) for(s=[0,180]) rotate(s) translate([0,k_out+k_pu,k_pz]) rotate([90,0,90])
    translate([0,0,-(k_cw-0.4)/2]) rotate(a) k_latch();
// Screws for the preview only.
module k_screw(z) color("#c9ced2") for(s=[0,180]) rotate(s) translate([-k_bw/2,k_out+k_pu,z]) rotate([0,90,0]) {
    cylinder(r=1.5,h=25); translate([0,0,-2]) cylinder(r=2.75,h=2); }
// Example contents for the preview only.
function k_col(i)=["#e5484d","#f0883e","#f2c94c","#6fcf97","#2f9e5b","#4a90d9","#34495e","#b39ddb","#f7f7f5"][i%9];
module k_piece(l) rotate([90,0,90]) linear_extrude(l) rotate(0) circle(d=tile_height/cos(30)-0.1,$fn=6);
module k_plate_demo(p,n,t,col) color(col) { linear_extrude(t) k_comb(p,n,-0.15);
    for(c=k_cells(n)) translate([each k_pos(c,p),t-e]) rotate(30) cylinder(d=9,h=2.5,$fn=6); }
module k_demo(kind,i=0){
    if(kind=="base" && k_rect && corner_wells) color("#222") for(j=[0:14])
        translate([k_wx/2-7-(j%3)*6.3,k_in-7-floor(j/3)*6.3,k_floor+max(0,kh_base-k_seat-0.4-k_floor-corner_depth)+3.2]) sphere(d=6);
    if(kind=="base") for(j=[0:plates-1]) translate([0,0,k_floor+plate_lift+0.1+j*plate_stack_pitch])
        k_plate_demo(k_pitch,3,plate_height-3,["#e5484d","#34495e","#f0883e","#222222"][j%4]);
    if(kind=="lanes") for(r=[0:5]){
        y=(r-2.5)*k_lane; n=k_n(r);
        for(j=[0:n-1]) color(i%2==0||j%3>0?"#f4f4f1":k_col(j+r)) translate([k_x0(r)+lane_slack/2+j*tile_stack_pitch,y,k_floor+tile_height/2+0.1]) k_piece(tile_stack_pitch-0.3);
    }
    if(kind=="blocks") for(c=k_grid) if(!k_finger(c)) translate([each k_pos(c,k_cp),k_floor+0.1]) rotate(30)
        color(k_col(c[0]+2*c[1]+9)){ cylinder(d=tile_height/cos(30)-0.1,h=block_height-3,$fn=6); cylinder(d=9,h=block_height-0.2,$fn=6); }
    if(kind=="parts"){
        top=kh_parts-k_seat-0.4;
        for(j=[0:1]) translate([0,3+k_pitch*1.443,k_floor+0.1+j*6]) k_plate_demo(k_pitch,1,5.5,["#8d6e63","#f3d9cf"][j]);
        if(!(k_rect && corner_wells)) color("#222") for(j=[0:14]) translate([k_pitch*1.5+12+(j%4)*6.3,11+floor(j/4)*6.3,top-marble_depth+3.2]) sphere(d=6);
        for(j=[0:4]) translate([-44+j*24,-29-(j%2)*18,k_floor+0.1]) rotate(j*60)
            color(k_col(j)) for(a=[0,1]) translate([a*k_pitch,0,0]) rotate(30){ cylinder(d=tile_height/cos(30),h=6,$fn=6); cylinder(d=9,h=8.5,$fn=6);}
    }
}
// Example small plates on edge in a row starting at x.
module s_demo(n,x,count,z) for(j=[0:count-1]) color(k_col(j%4==0?j+n:n==3?4:3)) translate([x+0.3+j*small_plate_pitch,0,z+(n==3?0:s_gap)+0.02])
    rotate([90,0,90]) linear_extrude(small_plate_pitch-0.4) s_outline(n,-0.05);
module k_sorted_demo(){
    top=kh_parts-k_seat-0.4;
    for(j=[0:2]) translate([s_fx,s_y0,k_floor+0.1+j*6]) k_plate_demo(k_pitch,1,5.5,k_col(j*3+1));
    translate([0,s_y0,0]) s_demo(3,s_x3[0],10,max(k_floor,top-s_h3-1));
    translate([0,s_y2,0]) s_demo(2,s_x2[0],10,max(k_floor,top-s_h2-1));
    color("#222") for(j=[0:14]) translate([20+(j%5)*6.3,s_y0+s_hb+9+floor(j/5)*6.3,top-marble_depth+3.2]) sphere(d=6);
}
// Usable length of lane r (0..5), limited by the sloping end walls at the tile's widest point.
function k_len(r)=k_rect?k_wx:2*(k_in/cos(30)-(abs(r-2.5)*k_lane+tile_width/2)/sqrt(3))-0.6;
function k_n(r)=floor((k_len(r)-k_run(1)+0.001)/tile_stack_pitch)+1;    // whole tiles between stops
function k_x0(r)=-k_run(k_n(r))/2;                                      // start of the lane
function k_sum(v,i=0)=i<len(v)?v[i]+k_sum(v,i+1):0;
k_tiles=k_sum([for(r=[0:5]) k_n(r)]);
k_stack=concat(["base"],[for(i=[1:1:kit_lane_trays]) "lanes"],[for(i=[1:1:kit_block_trays]) "blocks"],kit_parts_tray?["parts"]:[],kit_sorted_tray?["sorted"]:[]);
function k_height(m)=m=="base"?kh_base:m=="lanes"?kh_lanes:m=="blocks"?kh_blocks:kh_parts;
function k_z(i)=i==0?0:k_z(i-1)+k_height(k_stack[i-1])-k_seat;
module k_module(m){
    if(m=="base") k_base(); if(m=="lanes") k_lanes(); if(m=="blocks") k_blocks(); if(m=="parts") k_parts(); if(m=="sorted") k_sorted();
}
module k_view(){
    n=len(k_stack);
    for(i=[0:n-1]) translate([0,0,k_z(i)+i*kit_explode]){
        color(["#3f6b7a","#5b93a5"][i%2]) k_module(k_stack[i]);
        if(kit_contents) { k_demo(k_stack[i],i); if(k_stack[i]=="sorted") k_sorted_demo(); }
        k_screw(k_height(k_stack[i])-k_sz);
        if(i>0) { k_screw(k_pz); color("#e78351") k_latches(kit_explode>0?40:0); }
    }
    translate([0,0,k_z(n-1)+k_height(k_stack[n-1])-k_seat+n*kit_explode]){
        color("#3f6b7a") k_lid();
        k_screw(k_pz); color("#e78351") k_latches(kit_explode>0?40:0);
        if(kit_contents && kit_explode>0 && kit_lid_top!="flat") translate([0,0,5.1]) k_plate_demo(k_pitch,3,plate_height-3,"#7cc142");
    }
}
// Two copies of this slice plus one latch and two screws test the lane width, the joint and the latch.
module k_test() intersection(){ k_lanes(); translate([-22,k_in-k_lane-4,-1]) cube([44,60,99]); }
module k_plate_test() linear_extrude(1.6) difference(){ k_comb(k_pitch,3,3); k_comb(k_pitch,3,0.8); }
module kit(){
    assert(plate_height>3 && block_height>3 && parts_depth>0 && marble_depth>5);
    n=len(k_stack);
    echo("Kit outside mm: width, depth across latch mounts, closed height",
        2*k_ox,2*(k_out+k_pu+k_ear),k_z(n-1)+k_height(k_stack[n-1])-k_seat+kh_lid);
    echo("Tiles per tracks tray, total lane mm",k_tiles,k_tiles*tile_stack_pitch);
    echo("Upright blocks per tray, finger cells",len([for(c=k_grid) if(!k_finger(c)) 1]),len([for(c=k_grid) if(k_finger(c)) 1]));
    echo("Modules, latches to print, M3 x 25 screws",k_stack,2*n,4*n);
    if(kit_sorted_tray || model=="kit_sorted") echo("Sorted tray, estimated 7-hex, 3-hex and 2-hex plates",
        s_flowers(parts_depth-0.4),s_count(s_x3[1]-s_x3[0]),s_count(s_x2[1]-s_x2[0]));
    if(model=="kit_view") k_view();
    if(model=="kit_base") k_base();
    if(model=="kit_lanes") k_lanes();
    if(model=="kit_blocks") k_blocks();
    if(model=="kit_parts") k_parts();
    if(model=="kit_sorted") k_sorted();
    if(model=="kit_lid") k_lid();
    if(model=="kit_latch") k_latch();
    if(model=="kit_test") k_test();
    if(model=="kit_plate_test") k_plate_test();
}
if(model[0]=="k") kit();
else if(model=="gridfinity") organizer(true);
else if(model=="bin" || model=="tile_gauge") organizer(false);
else case_model();

// ------------ Embedded RuggedBoxV1 case geometry and defaults ------------
// Trimmed to what this file uses: feet, dividers, box inserts and the print layout are left out.
// Case dimensions and station counts are driven by the workshop.
polyLvl = 8;
internalBoxWidthXMm = cavity[0];
internalboxLengthYMm = cavity[1];
internalboxBottomHeightZMm = c_bh;
internalBoxTopHeightZMm = c_th;
boxWallWidthMm = 3.0;
boxChamferRadiusMm = 4;
boxSealType = use_gasket?2:1;
boxCircularSealRadius = 1.1;
gasketSlotWidth = 2.2;
gasketSlotDepth = 2.2;
gasketTolerance = 0.2;
additionalGasketHeight = 0.1;
rimWidthMm = 2;
rimHeightMm = 3;
numSideSupportRibs = 2;
ribCenterOffsetMm = 5;
supportRibThickness = 2;
supportRibWidth = 4;
openingTolerance = 0.1;
hingeTotalWidthMm = 25;
hingeRadiusMm = 4;
hingeOutsideWidth = 6;
hingeCenterOffsetMm = c_off(c_station);
hingeScrewLargeRadiusMm = 1.7;
hingeScrewSmallRadiusMm = 1.45;
hingeToleranceMm = 0.2;
latchSupportTotalWidth = 25;
latchCenterOffsetMm = c_off(c_station);
latchSupportWidth = 4;
latchScrewPositionPct = 50;
latchSupportRadius = 4;
latchToloerance = 0.2;
latchScrewLargeRadiusMm = 1.7;
latchScrewSmallRadiusMm = 1.45;
latchOpenerLengthMultiplier = 1.4;
latchOpenerAngle = 10;
latchClipCutoutAngle = 25;
boxWidthXMm = internalBoxWidthXMm + (2*boxWallWidthMm);
boxLengthYMm = internalboxLengthYMm + (2*boxWallWidthMm);
boxTopHeightZMm = internalBoxTopHeightZMm + boxWallWidthMm;
boxBottomHeightZMm = internalboxBottomHeightZMm + boxWallWidthMm;

module BoxTop() {
    difference() {
        union() {
            rotate([180,0,0]) translate([0,-boxLengthYMm,-openingTolerance])
                BoxShellBase(boxTopHeightZMm);
            BoxCircularSealExtrude(boxCircularSealRadius-openingTolerance,0.3*boxCircularSealRadius);
            translate([boxWidthXMm,0,0])
            rotate([0,0,180])
            translate([0,-boxLengthYMm,0]) // add back in the rim width
            rotate([180,0,0]) translate([0,-boxLengthYMm,-openingTolerance]) LatchMount(latchSupportTotalWidth, latchSupportWidth, latchScrewPositionPct, boxTopHeightZMm, latchSupportRadius, latchToloerance);
            TopStandardHinge();
        };
        // Cut off anything over/under the top/bottom of the case
        translate([-(boxWidthXMm/2), -(boxLengthYMm/2), boxTopHeightZMm+openingTolerance]) cube([boxWidthXMm*2,boxLengthYMm*2, boxTopHeightZMm*10]);

        // Cut off anything in the inside of the case
        rotate([180,0,0]) translate([0,-boxLengthYMm,-openingTolerance])
            difference() {
                translate([0,0,-(boxTopHeightZMm-boxWallWidthMm-.01)]) cube([boxWidthXMm, boxLengthYMm, boxTopHeightZMm-boxWallWidthMm-.02]);
                BoxShellBase(boxTopHeightZMm, boxChamferRadiusMm*2);
            }
    }
}

module BoxBottom() {
    difference() {
        union() {
            BoxShellBase(boxBottomHeightZMm);
            LatchMount(latchSupportTotalWidth, latchSupportWidth, latchScrewPositionPct, boxBottomHeightZMm, latchSupportRadius, latchToloerance);
            BotomStandardHinge();
        }
        // Cut off anything over/under the top/bottom of the case
        translate([-(boxWidthXMm/2), -(boxLengthYMm/2), -boxBottomHeightZMm*11]) cube([boxWidthXMm*2,boxLengthYMm*2, boxBottomHeightZMm*10]);

        // Cutout the seal
        if(boxSealType == 2) {
            BoxGasketSealExtrude(gasketSlotWidth,gasketSlotDepth,-(gasketSlotDepth/2)+.01);
        }
        else {
            BoxCircularSealExtrude(boxCircularSealRadius,0.3*boxCircularSealRadius);
        }

        // Cut off anything in the inside of the case
        difference() {
            translate([0,0,-(boxBottomHeightZMm-boxWallWidthMm-.01)]) cube([boxWidthXMm, boxLengthYMm, boxBottomHeightZMm-boxWallWidthMm-.02]);
            BoxShellBase(boxBottomHeightZMm, boxChamferRadiusMm);
        }
    }
}

module BoxCircularSealExtrude(radius, zOffset) {
    pivotDistanceFromWall = max(boxChamferRadiusMm, boxWallWidthMm);

    translate([pivotDistanceFromWall,boxWallWidthMm-((boxWallWidthMm+rimWidthMm)/2),zOffset])
        rotate([0,90,0]) linear_extrude(boxWidthXMm-(2*pivotDistanceFromWall)) circle(radius, $fn=64);
    translate([pivotDistanceFromWall,boxLengthYMm-boxWallWidthMm+((boxWallWidthMm+rimWidthMm)/2),zOffset])
        rotate([0,90,0]) linear_extrude(boxWidthXMm-(2*pivotDistanceFromWall)) circle(radius, $fn=64);
    translate([boxWallWidthMm-((boxWallWidthMm+rimWidthMm)/2),pivotDistanceFromWall,zOffset])
        rotate([-90,0,0]) linear_extrude(boxLengthYMm-(2*pivotDistanceFromWall)) circle(radius, $fn=64);
    translate([boxWidthXMm-boxWallWidthMm+((boxWallWidthMm+rimWidthMm)/2),pivotDistanceFromWall,zOffset])
        rotate([-90,0,0]) linear_extrude(boxLengthYMm-(2*pivotDistanceFromWall)) circle(radius, $fn=64);

    translate([pivotDistanceFromWall,pivotDistanceFromWall,zOffset])
        rotate([0,0,180]) rotate_extrude(angle = 90, $fn=polyLvl) translate([(pivotDistanceFromWall+(pivotDistanceFromWall-boxWallWidthMm)+rimWidthMm)/2,0]) circle(radius, $fn=64);
    translate([pivotDistanceFromWall,boxLengthYMm-pivotDistanceFromWall,zOffset])
        rotate([0,0,90]) rotate_extrude(angle = 90, $fn=polyLvl) translate([(pivotDistanceFromWall+(pivotDistanceFromWall-boxWallWidthMm)+rimWidthMm)/2,0]) circle(radius, $fn=64);
    translate([pivotDistanceFromWall+boxWidthXMm-(2*pivotDistanceFromWall),boxLengthYMm-pivotDistanceFromWall,zOffset])
        rotate([0,0,0]) rotate_extrude(angle = 90, $fn=polyLvl) translate([(pivotDistanceFromWall+(pivotDistanceFromWall-boxWallWidthMm)+rimWidthMm)/2,0]) circle(radius, $fn=64);
    translate([pivotDistanceFromWall+boxWidthXMm-(2*pivotDistanceFromWall),pivotDistanceFromWall,zOffset])
        rotate([0,0,270]) rotate_extrude(angle = 90, $fn=polyLvl) translate([(pivotDistanceFromWall+(pivotDistanceFromWall-boxWallWidthMm)+rimWidthMm)/2,0]) circle(radius, $fn=64);
}

module BoxGasketSealExtrude(gasketWidth, gasketDepth, zOffset) {
    pivotDistanceFromWall = max(boxChamferRadiusMm, boxWallWidthMm);

    translate([pivotDistanceFromWall,boxWallWidthMm-((boxWallWidthMm+rimWidthMm)/2),zOffset])
        rotate([0,90,0]) rotate([0,0,90]) linear_extrude(boxWidthXMm-(2*pivotDistanceFromWall)) Gasket2D(gasketWidth, gasketDepth);
    translate([pivotDistanceFromWall,boxLengthYMm-boxWallWidthMm+((boxWallWidthMm+rimWidthMm)/2),zOffset])
        rotate([0,90,0]) rotate([0,0,90])linear_extrude(boxWidthXMm-(2*pivotDistanceFromWall)) Gasket2D(gasketWidth, gasketDepth);
    translate([boxWallWidthMm-((boxWallWidthMm+rimWidthMm)/2),pivotDistanceFromWall,zOffset])
        rotate([-90,0,0]) linear_extrude(boxLengthYMm-(2*pivotDistanceFromWall)) Gasket2D(gasketWidth, gasketDepth);
    translate([boxWidthXMm-boxWallWidthMm+((boxWallWidthMm+rimWidthMm)/2),pivotDistanceFromWall,zOffset])
        rotate([-90,0,0]) linear_extrude(boxLengthYMm-(2*pivotDistanceFromWall)) Gasket2D(gasketWidth, gasketDepth);

    translate([pivotDistanceFromWall,pivotDistanceFromWall,zOffset])
        rotate([0,0,180]) rotate_extrude(angle = 90, $fn=polyLvl) translate([(pivotDistanceFromWall+(pivotDistanceFromWall-boxWallWidthMm)+rimWidthMm)/2,0]) Gasket2D(gasketWidth, gasketDepth);
    translate([pivotDistanceFromWall,boxLengthYMm-pivotDistanceFromWall,zOffset])
        rotate([0,0,90]) rotate_extrude(angle = 90, $fn=polyLvl) translate([(pivotDistanceFromWall+(pivotDistanceFromWall-boxWallWidthMm)+rimWidthMm)/2,0]) Gasket2D(gasketWidth, gasketDepth);
    translate([pivotDistanceFromWall+boxWidthXMm-(2*pivotDistanceFromWall),boxLengthYMm-pivotDistanceFromWall,zOffset])
        rotate([0,0,0]) rotate_extrude(angle = 90, $fn=polyLvl) translate([(pivotDistanceFromWall+(pivotDistanceFromWall-boxWallWidthMm)+rimWidthMm)/2,0]) Gasket2D(gasketWidth, gasketDepth);
    translate([pivotDistanceFromWall+boxWidthXMm-(2*pivotDistanceFromWall),pivotDistanceFromWall,zOffset])
        rotate([0,0,270]) rotate_extrude(angle = 90, $fn=polyLvl) translate([(pivotDistanceFromWall+(pivotDistanceFromWall-boxWallWidthMm)+rimWidthMm)/2,0]) Gasket2D(gasketWidth, gasketDepth);
}

module Gasket2D(gasketWidth, gasketDepth) {
    translate([-gasketWidth/2, -gasketDepth/2]) square([gasketWidth,gasketDepth]);
}

module StandardLatch(latchSupportTotalWidth, latchSupportWidth, latchScrewPositionPct, latchSupportRadius, latchToloerance) {
    latchInsideWidthMm = latchSupportTotalWidth - (2*latchSupportWidth) - (2*latchToloerance);

    latchSpacing = (boxWidthXMm - (numberOfLatches*latchSupportTotalWidth)) / (numberOfLatches + 1);

    translate([boxWidthXMm,0,0])
    rotate([0,0,180])
    translate([0,-boxLengthYMm,0]) // add back in the rim width
    translate([0,rimWidthMm,0]) // add back in the rim width
        for (h =[1:numberOfLatches]) {
            actualLatchCenterOffsetMm =
                h < (numberOfLatches+1)/2
                    ? -latchCenterOffsetMm
                    : h == (numberOfLatches+1)/2
                        ? 0
                        : latchCenterOffsetMm;
            latchX = (h*latchSpacing)+((h-1)*latchSupportTotalWidth)+latchSupportWidth+latchToloerance+actualLatchCenterOffsetMm;

            // Generate the latches as if they are connected to the case
            translate([latchX,boxLengthYMm+latchSupportRadius,(openingTolerance)+(boxTopHeightZMm*(latchScrewPositionPct/100))])
                rotate([90,0,90])
                    linear_extrude(latchInsideWidthMm)
                        StandardLatch2D(latchScrewPositionPct, latchSupportRadius);
        }
}

module StandardLatch2D(latchScrewPositionPct, latchSupportRadius) {
    rimCutoutPositionAdj = rimWidthMm;
    rimCutoutRadius = (rimWidthMm*1.5)+rimHeightMm;

    difference() {
        union() {
            circle(latchSupportRadius, $fn=polyLvl);
            translate([0,-(boxTopHeightZMm*(latchScrewPositionPct/100))-(boxBottomHeightZMm*(latchScrewPositionPct/100))-openingTolerance]) circle(latchSupportRadius, $fn=polyLvl);
            translate([-latchSupportRadius,-(boxTopHeightZMm*(latchScrewPositionPct/100))-(boxBottomHeightZMm*(latchScrewPositionPct/100))-openingTolerance]) square([latchSupportRadius*2, (boxTopHeightZMm*(latchScrewPositionPct/100))+(boxBottomHeightZMm*(latchScrewPositionPct/100))+openingTolerance]);

        translate([0,-(boxTopHeightZMm*(latchScrewPositionPct/100))-(boxBottomHeightZMm*(latchScrewPositionPct/100))-openingTolerance])
            rotate(-(90-latchOpenerAngle))
                translate([0,latchScrewLargeRadiusMm])
                    union() {
                        latchOpenerLength = (latchSupportRadius-latchScrewLargeRadiusMm)*2;
                        square([latchOpenerLength*latchOpenerLengthMultiplier,latchSupportRadius-latchScrewLargeRadiusMm]);
                        translate([latchOpenerLength*latchOpenerLengthMultiplier, (latchSupportRadius-latchScrewLargeRadiusMm)/2]) circle((latchSupportRadius-latchScrewLargeRadiusMm)/2, $fn=polyLvl);
                    }
        }
        // Cutout the screw holes
        circle(latchScrewLargeRadiusMm, $fn=100);
            translate([0,-(boxTopHeightZMm*(latchScrewPositionPct/100))-(boxBottomHeightZMm*(latchScrewPositionPct/100))-openingTolerance]) circle(latchScrewLargeRadiusMm, $fn=100);

        translate([0,-(boxTopHeightZMm*(latchScrewPositionPct/100))-(boxBottomHeightZMm*(latchScrewPositionPct/100))-openingTolerance])
            rotate(-45)
                translate([-latchSupportRadius*4,-latchScrewLargeRadiusMm])
                    square([latchSupportRadius*4,latchScrewLargeRadiusMm*2]);
        translate([0,-(boxTopHeightZMm*(latchScrewPositionPct/100))-(boxBottomHeightZMm*(latchScrewPositionPct/100))-openingTolerance])
            rotate(latchClipCutoutAngle)
                translate([-latchSupportRadius*4,0])
                    square([latchSupportRadius*4,boxTopHeightZMm]);

        translate([-latchSupportRadius-rimCutoutPositionAdj,(-(boxTopHeightZMm*(latchScrewPositionPct/100))-(boxBottomHeightZMm*(latchScrewPositionPct/100))-openingTolerance)/2])
        circle(r = rimCutoutRadius, $fn=polyLvl*2);
    }
}

module LatchMount(latchSupportTotalWidth, latchSupportWidth, latchScrewPositionPct, caseSectionHeight, latchSupportRadius, latchToloerance, mountOffset=undef) {
    latchInsideWidthMm = latchSupportTotalWidth - (2*latchSupportWidth) - (2*latchToloerance);

    latchSpacing = (boxWidthXMm - (numberOfLatches*latchSupportTotalWidth)) / (numberOfLatches + 1);

    translate([boxWidthXMm,0,0])
    rotate([0,0,180])
    translate([0,-boxLengthYMm,0]) // add back in the rim width
        for (h =[1:numberOfLatches]) {
            actualLatchCenterOffsetMm =
                h < (numberOfLatches+1)/2
                    ? -(mountOffset==undef?latchCenterOffsetMm:mountOffset)
                    : h == (numberOfLatches+1)/2
                        ? 0
                        : (mountOffset==undef?latchCenterOffsetMm:mountOffset);
            latchMountX = (h*latchSpacing)+((h-1)*latchSupportTotalWidth)+latchSupportWidth+latchToloerance+actualLatchCenterOffsetMm;

            difference () {
                union() {
                    // Main latch cylinder
                    translate([latchMountX-(latchSupportWidth+latchToloerance),(boxLengthYMm+latchSupportRadius)+rimWidthMm,-((latchScrewPositionPct/100)*caseSectionHeight)]) rotate([0,90,0])
                        cylinder(latchSupportWidth,latchSupportRadius,latchSupportRadius, $fn=polyLvl);
                    translate([latchMountX+latchInsideWidthMm+latchToloerance,(boxLengthYMm+latchSupportRadius)+rimWidthMm,-((latchScrewPositionPct/100)*caseSectionHeight)]) rotate([0,90,0])
                        cylinder(latchSupportWidth,latchSupportRadius,latchSupportRadius, $fn=polyLvl);

                    translate([latchMountX-latchToloerance,boxLengthYMm+(latchSupportRadius*2)+rimWidthMm,-((latchScrewPositionPct/100)*caseSectionHeight)]) rotate([90,0,-90]) linear_extrude(latchSupportWidth) square([(latchSupportRadius*2)+rimWidthMm, ((latchScrewPositionPct/100)*caseSectionHeight)]);
                    translate([latchMountX+latchInsideWidthMm+latchToloerance+latchSupportWidth,boxLengthYMm+(latchSupportRadius*2)+rimWidthMm,-((latchScrewPositionPct/100)*caseSectionHeight)]) rotate([90,0,-90]) linear_extrude(latchSupportWidth) square([(latchSupportRadius*2)+rimWidthMm, ((latchScrewPositionPct/100)*caseSectionHeight)]);

                    // ribs
                    translate([latchMountX-latchToloerance,boxLengthYMm-(boxChamferRadiusMm),0]) rotate([90,0,-90]) linear_extrude(latchSupportWidth) Wall2D(boxWallWidthMm, (rimWidthMm*2), caseSectionHeight, false);
                    translate([latchMountX+latchInsideWidthMm+latchToloerance+latchSupportWidth,boxLengthYMm-(boxChamferRadiusMm),0]) rotate([90,0,-90]) linear_extrude(latchSupportWidth) Wall2D(boxWallWidthMm, (rimWidthMm*2), caseSectionHeight, false);

                    // Attach the hinge to the top
                    adjustment = sqrt((latchSupportRadius^2)/2);
                    hingeConnectorHeight = sqrt(latchSupportRadius^2+latchSupportRadius^2) + (latchSupportRadius-adjustment);
                    union() {
                        translate([0, adjustment+rimWidthMm, -(latchSupportRadius-adjustment)-(2*adjustment)-((latchScrewPositionPct/100)*caseSectionHeight)])
                            translate([latchMountX-(latchSupportWidth+latchToloerance),(boxLengthYMm+latchSupportRadius),latchSupportRadius])
                                rotate([45,0,0])
                                    // TODO: calculate the langth of the attachment piece, don't just use 6 :-/
                                    translate([0,-latchSupportRadius*6,0])
                                        cube([latchSupportWidth, latchSupportRadius*6, hingeConnectorHeight]);
                        translate([0, adjustment+rimWidthMm, -(latchSupportRadius-adjustment)-(2*adjustment)-((latchScrewPositionPct/100)*caseSectionHeight)])
                            translate([latchMountX+latchInsideWidthMm+latchToloerance,(boxLengthYMm+latchSupportRadius),latchSupportRadius])
                                rotate([45,0,0])
                                    // TODO: calculate the langth of the attachment piece, don't just use 6 :-/
                                    translate([0,-latchSupportRadius*6,0])
                                        cube([latchSupportWidth, latchSupportRadius*6, hingeConnectorHeight]);
                    }
                };
                // Cut the screw hole out
                translate([latchMountX-((latchSupportWidth+latchToloerance)+.1),boxLengthYMm+latchSupportRadius+rimWidthMm,-((latchScrewPositionPct/100)*caseSectionHeight)]) rotate([0,90,0])
                    cylinder(latchInsideWidthMm+(latchSupportWidth*2)+(latchToloerance*2)+.2,latchScrewSmallRadiusMm,latchScrewSmallRadiusMm, $fn=100);
            }
    }
}

module BotomStandardHinge() {
    hingeInsideWidthMm = hingeTotalWidthMm - (2*hingeOutsideWidth) - (2*hingeToleranceMm);

    hingeSpacing = (boxWidthXMm - (numberOfHinges*hingeTotalWidthMm)) / (numberOfHinges + 1);

    translate([0,rimWidthMm,0]) // add back in the rim width
        for (h =[1:numberOfHinges]) {
            actualHingeCenterOffsetMm =
                h < (numberOfHinges+1)/2
                    ? -hingeCenterOffsetMm
                    : h == (numberOfHinges+1)/2
                        ? 0
                        : hingeCenterOffsetMm;
            hingeX = (h*hingeSpacing)+((h-1)*hingeTotalWidthMm)+hingeOutsideWidth+hingeToleranceMm+actualHingeCenterOffsetMm;

            difference () {
                union() {
                    // Main hinge cylinder
                    translate([hingeX-(hingeOutsideWidth+hingeToleranceMm),boxLengthYMm+hingeRadiusMm+openingTolerance,openingTolerance/2]) rotate([0,90,0])
                        cylinder(hingeOutsideWidth,hingeRadiusMm,hingeRadiusMm, $fn=polyLvl);
                    translate([hingeX+hingeInsideWidthMm+hingeToleranceMm,boxLengthYMm+hingeRadiusMm+openingTolerance,openingTolerance/2]) rotate([0,90,0])
                        cylinder(hingeOutsideWidth,hingeRadiusMm,hingeRadiusMm, $fn=polyLvl);

                    // ribs
                    translate([hingeX-hingeToleranceMm,boxLengthYMm-(boxChamferRadiusMm+rimWidthMm),0]) rotate([90,0,-90]) linear_extrude(hingeOutsideWidth) Wall2D(boxWallWidthMm, supportRibThickness, boxBottomHeightZMm, false);
                    translate([hingeX+hingeInsideWidthMm+hingeToleranceMm+hingeOutsideWidth,boxLengthYMm-(boxChamferRadiusMm+rimWidthMm),0]) rotate([90,0,-90]) linear_extrude(hingeOutsideWidth) Wall2D(boxWallWidthMm, supportRibThickness, boxBottomHeightZMm, false);

                    // Attach the hinge to the top
                    adjustment = sqrt((hingeRadiusMm^2)/2);
                    hingeConnectorHeight = sqrt(hingeRadiusMm^2+hingeRadiusMm^2) + (hingeRadiusMm-adjustment);
                    union() {
                        translate([0, adjustment, -(hingeRadiusMm-adjustment)-(2*adjustment)])
                            translate([hingeX-(hingeOutsideWidth+hingeToleranceMm),(boxLengthYMm+openingTolerance+hingeRadiusMm),hingeRadiusMm+(openingTolerance/2)])
                                rotate([45,0,0])
                                    // TODO: calculate the langth of the attachment piece, don't just use 6 :-/
                                    translate([0,-hingeRadiusMm*6,0])
                                        cube([hingeOutsideWidth, hingeRadiusMm*6, hingeConnectorHeight]);
                        translate([0, adjustment, -(hingeRadiusMm-adjustment)-(2*adjustment)])
                            translate([hingeX+hingeInsideWidthMm+hingeToleranceMm,(boxLengthYMm+openingTolerance+hingeRadiusMm),hingeRadiusMm+(openingTolerance/2)])
                                rotate([45,0,0])
                                    // TODO: calculate the langth of the attachment piece, don't just use 6 :-/
                                    translate([0,-hingeRadiusMm*6,0])
                                        cube([hingeOutsideWidth, hingeRadiusMm*6, hingeConnectorHeight]);
                    }
                };
                // Cut the screw hole out
                translate([hingeX-((hingeOutsideWidth+hingeToleranceMm)+.1),boxLengthYMm+hingeRadiusMm+openingTolerance,openingTolerance/2]) rotate([0,90,0])
                    cylinder(hingeInsideWidthMm+(hingeOutsideWidth*2)+(hingeToleranceMm*2)+.2,hingeScrewSmallRadiusMm,hingeScrewSmallRadiusMm, $fn=100);
        }
    }
}

module TopStandardHinge() {
    hingeInsideWidthMm = hingeTotalWidthMm - (2*hingeOutsideWidth) - (2*hingeToleranceMm);

    hingeSpacing = (boxWidthXMm - (numberOfHinges*hingeTotalWidthMm)) / (numberOfHinges + 1);

    translate([0,rimWidthMm,0]) // add back in the rim width
        for (h =[1:numberOfHinges]) {
            actualHingeCenterOffsetMm =
                h < (numberOfHinges+1)/2
                    ? -hingeCenterOffsetMm
                    : h == (numberOfHinges+1)/2
                        ? 0
                        : hingeCenterOffsetMm;
            hingeX = (h*hingeSpacing)+((h-1)*hingeTotalWidthMm)+hingeOutsideWidth+hingeToleranceMm+actualHingeCenterOffsetMm;

            difference () {
                union() {
                    // Main hinge cylinder
                    translate([hingeX,boxLengthYMm+hingeRadiusMm+openingTolerance,openingTolerance/2]) rotate([0,90,0])
                        cylinder(hingeInsideWidthMm,hingeRadiusMm,hingeRadiusMm, $fn=polyLvl);

                    // support ribs
                    translate([0,boxLengthYMm-2,openingTolerance]) rotate([180,0,0]) translate([hingeX,boxChamferRadiusMm,0]) rotate([90,0,90]) linear_extrude(hingeInsideWidthMm) Wall2D(boxWallWidthMm, supportRibThickness, boxTopHeightZMm, false);

                    // Attach the hinge to the top
                    adjustment = sqrt((hingeRadiusMm^2)/2);
                    hingeConnectorHeight = sqrt(hingeRadiusMm^2+hingeRadiusMm^2) + (hingeRadiusMm-adjustment);
                    translate([0, adjustment, -(hingeRadiusMm-adjustment)])
                        translate([hingeX,(boxLengthYMm+openingTolerance+hingeRadiusMm),hingeRadiusMm+(openingTolerance/2)])
                            rotate([-45,0,0])
                                // TODO: calculate the langth of the attachment piece, don't just use 6 :-/
                                translate([0,-hingeRadiusMm*6,-hingeConnectorHeight])
                                    cube([hingeInsideWidthMm, hingeRadiusMm*6, hingeConnectorHeight]);
                };
                // Cut the screw hole out
                translate([hingeX-.1,boxLengthYMm+hingeRadiusMm+openingTolerance,openingTolerance/2]) rotate([0,90,0])
                    cylinder(hingeInsideWidthMm+.2,hingeScrewLargeRadiusMm,hingeScrewLargeRadiusMm, $fn=100);
        }
    }
}

module BoxShellBase(height, additionalShellThickness = 0) {
    // Bottom
    translate([boxChamferRadiusMm,boxChamferRadiusMm,-height]) cube([boxWidthXMm-(2*boxChamferRadiusMm), boxLengthYMm-(2*boxChamferRadiusMm), boxWallWidthMm]);
    // Corners
    translate([boxChamferRadiusMm,boxChamferRadiusMm]) rotate_extrude(angle = 90, $fn=polyLvl) Wall2D(boxWallWidthMm, additionalShellThickness, height, true, true);
    translate([boxWidthXMm,0,0]) rotate([0,0,90]) translate([boxChamferRadiusMm,boxChamferRadiusMm]) rotate_extrude(angle = 90, $fn=polyLvl) Wall2D(boxWallWidthMm, additionalShellThickness, height, true, true);
    translate([boxWidthXMm,boxLengthYMm,0]) rotate([0,0,180]) translate([boxChamferRadiusMm,boxChamferRadiusMm]) rotate_extrude(angle = 90, $fn=polyLvl) Wall2D(boxWallWidthMm, additionalShellThickness, height, true, true);
    translate([0,boxLengthYMm,0]) rotate([0,0,270]) translate([boxChamferRadiusMm,boxChamferRadiusMm]) rotate_extrude(angle = 90, $fn=polyLvl) Wall2D(boxWallWidthMm, additionalShellThickness, height, true, true);
    // Sides
    translate([boxChamferRadiusMm,boxChamferRadiusMm]) rotate([90,0,90]) linear_extrude(boxWidthXMm-(2*boxChamferRadiusMm)) Wall2D(boxWallWidthMm, additionalShellThickness, height, true, false);
    translate([boxWidthXMm-boxChamferRadiusMm,boxLengthYMm-boxChamferRadiusMm]) rotate([90,0,270]) linear_extrude(boxWidthXMm-(2*boxChamferRadiusMm)) Wall2D(boxWallWidthMm, additionalShellThickness, height, true, false);
    translate([boxWidthXMm-boxChamferRadiusMm,boxChamferRadiusMm]) rotate([90,0,180]) linear_extrude(boxLengthYMm-(2*boxChamferRadiusMm)) Wall2D(boxWallWidthMm, additionalShellThickness, height, true, false);
    translate([boxChamferRadiusMm,boxLengthYMm-boxChamferRadiusMm]) rotate([90,0,0]) linear_extrude(boxLengthYMm-(2*boxChamferRadiusMm)) Wall2D(boxWallWidthMm, additionalShellThickness, height, true, false);

    // Add side ribs
    for(x = [1:numSideSupportRibs]) {
        actualRibCenterOffsetMm =
                x < (numSideSupportRibs+1)/2
                    ? -ribCenterOffsetMm
                    : x == (numSideSupportRibs+1)/2
                        ? 0
                        : ribCenterOffsetMm;

        translate([boxChamferRadiusMm,(x*(((boxLengthYMm-(numSideSupportRibs*supportRibWidth))/(numSideSupportRibs+1))+supportRibWidth))+actualRibCenterOffsetMm,0]) rotate([90,0,0]) linear_extrude(supportRibWidth) Wall2D(boxWallWidthMm, supportRibThickness, height, false, false);
        translate([boxWidthXMm-boxChamferRadiusMm,(x*(((boxLengthYMm-(numSideSupportRibs*supportRibWidth))/(numSideSupportRibs+1))+supportRibWidth))-supportRibWidth+actualRibCenterOffsetMm,0]) rotate([90,0,180]) linear_extrude(supportRibWidth) Wall2D(boxWallWidthMm, supportRibThickness, height, false, false);
    }
}

// TODO: modify this so the bottom corner angle always starts at 60+ degrees.  be careful here so we can honor the poly counts and still connect correctly to the sides and bottom.
module Wall2D(wallThickness, additionalWallThickness, height, isRimIncluded, isForRotation) {
    floorChamferRadius = sqrt(boxChamferRadiusMm^2+boxChamferRadiusMm^2);
    chamferTrimAdj = sqrt(((floorChamferRadius-wallThickness)^2)/2);

    floorAddition = (boxChamferRadiusMm*2)-floorChamferRadius;

    additionCount = ceil(additionalWallThickness/wallThickness);

    difference() {
        // make it wider if asked for
        for(cnt = [0:additionCount]) {
            additionXAdj =
                (cnt == additionCount && ((additionalWallThickness % wallThickness) != 0))
                    ? ((cnt-1)*wallThickness)+(additionalWallThickness % wallThickness)
                    : cnt*wallThickness;

            translate([-boxChamferRadiusMm-(additionXAdj),0])
                union() {
                    // Add the rim
                    if(isRimIncluded) {
                        difference() {
                            // 45 degree angle chamfer
                            translate([0,-rimHeightMm]) circle(r = rimWidthMm, $fn=4);
                            translate([-rimWidthMm-.1,-rimHeightMm]) square([(rimWidthMm*2)+.2, rimWidthMm+.1]);
                            translate([0,-rimHeightMm-rimWidthMm-.1]) square([(rimWidthMm*2)+.2, (rimWidthMm*2)+.2]);
                        }

                        translate([-rimWidthMm,-rimHeightMm]) square([rimWidthMm,rimHeightMm]);
                    }

                    translate([0,-height + boxChamferRadiusMm]) square([wallThickness, height - boxChamferRadiusMm]);

                    translate([boxChamferRadiusMm-floorAddition, -height]) square([floorAddition, wallThickness]);

                    translate([floorChamferRadius, -height + boxChamferRadiusMm])
                        difference() {
                            translate([0,0]) circle(r = floorChamferRadius, $fn = polyLvl*2);
                            translate([0,0]) circle(r = (floorChamferRadius-wallThickness), $fn = polyLvl*2);
                            translate([-floorChamferRadius - .1,0]) square([(floorChamferRadius*2)+.2, floorChamferRadius + .1]);
                            if(wallThickness <= boxChamferRadiusMm) {
                                translate([-chamferTrimAdj,-floorChamferRadius - .1]) square([floorChamferRadius + chamferTrimAdj + .1, (floorChamferRadius*2)+.2]);
                            }
                            translate([-floorChamferRadius - .1,-(boxChamferRadiusMm*2)]) square([(floorChamferRadius*2)+.2, boxChamferRadiusMm]);
                        };
                }
        }

        // If we are rotating, we need to cut off any execess floor or wall on the other side of the y axis
        if(isForRotation) {
            translate([0,-(height*2)]) square([wallThickness*20, (height*2)+.2]);
        }
    }
}