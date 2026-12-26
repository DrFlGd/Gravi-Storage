// GraviTrax MICRO workshop | OpenSCAD 2021.01+ | millimetres
// Case geometry from the user-supplied RuggedBoxV1.scad, embedded below.
// One-kit stack: kit_* outputs. Hexagonal modules that stack, latch together and hold whole sets.
// Gridfinity: set model to gridfinity, then choose the layout. Its fit comes from the same
// settings as the kit: kit_gap, kit_head, lane_slack, block_gap, block_height and parts_depth.
// Rugged case: holders are built into the body unless include_insert is on.
// Keep include_insert, built_in_holders and layout identical for all case exports.
// F5: preview the assembly. F6, File > Export > STL: export individual parts.
// Print one body, one lid and one latch per front station (count in console).
// The source uses M3 screws as rear hinge pins, upper latch pivots and lower
// latch strikers. Each joint spans 25 mm. Print case_seal in TPU for gasket mode.
// Measure toy envelopes and stack pitch before printing a complete case.

/* [Output] */
model="kit_view"; // [kit_view:One-kit stack - assembly preview,kit_base:One-kit stack - baseplate module,kit_lanes:One-kit stack - tracks tray,kit_blocks:One-kit stack - blocks tray,kit_parts:One-kit stack - parts and marbles tray,kit_lid:One-kit stack - lid and build table,kit_latch:One-kit stack - latch,kit_test:One-kit stack - joint and lane test slice,kit_plate_test:One-kit stack - baseplate outline test,case_view:Rugged case - assembly preview,case_body:Rugged case - body,case_lid:Rugged case - lid,case_latch:Rugged case - latch,case_seal:Rugged case - TPU seal,case_insert:Rugged case - removable insert,gridfinity:Gridfinity bin,bin:Open bin,tile_gauge:Fit gauge - tile,plate_gauge:Fit gauge - plate]
// Contents of the Gridfinity bin, open bin or rugged case. Blocks and parts are for Gridfinity only.
layout="tiles"; // [tiles:One-unit tiles,plates:Honeycomb baseplates,blocks:Tall blocks standing up - Gridfinity,parts:Small plates marbles and parts - Gridfinity,loose:Loose pieces]

/* [Gridfinity bin] */
// Footprint in 42 mm units. Zero picks the smallest that fits the layout. Larger bins are filled
// with as many lanes, tiles or block cells as fit. The console lists the result.
grid_x=0; // [0:8]
grid_y=0; // [0:8]

/* [One-kit stack - fit settings also used by Gridfinity] */
// Footprint of the whole kit. Every module and the lid must use the same shape.
kit_shape="hex"; // [hex:Hexagonal,rect:Rectangular - more capacity]
// Build table holds a baseplate on top of the lid. Flat is a plain, smooth top.
kit_lid_top="table"; // [table:Build table,flat:Plain flat]
// Number of each tray in the assembly preview and latch count. The baseplate module holds "plates".
kit_lane_trays=3; // [0:8]
kit_block_trays=1; // [0:4]
kit_parts_tray=true;
// Gap between modules in the preview. Zero shows the stack closed and latched.
kit_explode=45; // [0:5:80]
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
// Inside depth of the parts tray, and of its marble pocket. Gridfinity rounds it to 7 mm units.
parts_depth=36; // [20:1:60]
marble_depth=14; // [8:1:30]

/* [Rugged case] */
// On: the organizer is a separate lift-out print. Off: the holders are part of the case body.
include_insert=false;
// Only used when include_insert is off. Turn off as well for a completely empty shell.
built_in_holders=true;
// Lid angle in the assembly preview. Set to zero to inspect the closed case.
opening=105; // [0:1:110]
// Clearance around a removable insert or bare payload, in addition to the curved-floor allowance.
case_gap=0.6; // [0.2:0.1:3]
lid_clearance=1.0; // [0.4:0.1:5]
// Use manual to set clear wall-to-wall X/Y and combined inside height.
case_size="auto"; // [auto,manual]
custom_cavity=[110,80,40];
// Share of the usable height below the seam. Each half reserves space for its latch mount.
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
// Case with built-in holders only: depth of the finger well in front of the plates.
finger_well = 16; // [10:1:30]
// Rectangular plate holders: wells for marbles and small parts in the four corners.
corner_wells = true;
corner_depth = 20; // [8:1:40]

/* [Loose pieces - tracks, special pieces or marbles] */
// Clear envelope per rectangular compartment. Increase length for long parts.
pocket_length = 65;
pocket_width = 32;
pocket_depth = 24;
pockets = 2; // [1:10]

/* [Print fit] */
// Clearance on EACH side of a part in the open bin and rugged case.
part_gap = 0.7; // [0.2:0.1:2]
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
mode=model=="tile_gauge"?"tiles":model=="plate_gauge"?"plates":layout;
nr=model=="tile_gauge"?1:lanes;
nt=model=="tile_gauge"?1:tiles_per_lane;
lane=tile_width+2*part_gap;
tx=tile_thickness+(nt-1)*tile_stack_pitch+2*part_gap;
ty=nr*lane+(nr-1)*wall;
px=plate_x+2*part_gap;
py=plate_y+2*part_gap;
ph=plate_height+(plates-1)*plate_stack_pitch;
sx=mode=="tiles"?tx:mode=="plates"?px:pocket_length;
sy=mode=="tiles"?ty:mode=="plates"?py:pockets*pocket_width+(pockets-1)*wall;
depth=mode=="tiles"?tile_height+part_gap:mode=="plates"?plate_lift+(model=="plate_gauge"?2:ph+part_gap):pocket_depth;
assert(min(tile_across,tile_width,tile_height,tile_thickness,tile_stack_pitch,plate_x,plate_y,plate_height,plate_stack_pitch,pocket_length,pocket_width,pocket_depth,thumb_width,plate_lift,finger_well,wall,floor_mm,part_gap)>0);
for(n=[lanes,tiles_per_lane,plates,pockets]) assert(n>=1 && floor(n)==n);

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
module tile_rows(w,d,n,h){
    pitch=(d+wall)/n;
    clear=pitch-wall;
    // Broaden the saddle toes when the grid adds width; lower hex faces stay supported.
    toe=(clear-tile_width)/2+tile_width/4-part_gap;
    for(i=[0:n-1]) translate([0,-d/2+i*pitch,0]){
        difference(){
            union(){
                profile(w,[[-e,-e],[toe,-e],[0,tile_height/2],[-e,tile_height/2]]);
                translate([0,clear,0]) mirror([0,1,0])
                    profile(w,[[-e,-e],[toe,-e],[0,tile_height/2],[-e,tile_height/2]]);
                if(i<n-1) block(0,clear+wall/2,-e,w,wall,min(h,tile_height*0.58));
            }
            slot(min(thumb_width,w*0.6),0.7,h+2,2*d+4);
        }
    }
}
// Solid surround with a pocket for the plate stack. oy shifts the pocket in Y.
// Hexagon around the honeycomb plate, with its two points cut off at plate_x.
module plate_outline(g) intersection(){
    square([plate_x+2*g,plate_y+2*g],center=true);
    scale([plate_x/140,plate_y/127.02]) circle(r=73.333+g/cos(30),$fn=6);
}
// Four corner wells in a w x d rectangle around a plate, with 2.4 mm of wall beside the plate
// pocket. band keeps the two ends clear for finger wells. Bottom edges are sloped for scooping.
module corner_well2d(w,d,sx,sy,oy,band,inset=0,xi=37) offset(r=3) offset(delta=-3-inset) difference(){
    translate([sx>0?xi:-w/2,sy>0?band:-d/2]) square([w/2-xi,d/2-band]);
    translate([0,oy]) plate_outline(part_gap+2.4);
}
module corner_well_cut(w,d,top,oy=0,band=1.2,xi=37) if(corner_wells) for(x=[-1,1],y=[-1,1]) hull(){
    bottom=max(0,top-corner_depth);
    translate([0,0,bottom]) linear_extrude(e) corner_well2d(w,d,x,y,oy,band,4,xi);
    translate([0,0,bottom+4]) linear_extrude(top-bottom+9) corner_well2d(w,d,x,y,oy,band,0,xi);
}
module plate_surround(w,d,h,oy=0,gap=0,wells=true){
    difference(){
        block(0,0,-e,w+2*e,d+2*e,h+e);
        translate([0,oy,-1]) linear_extrude(h+2) plate_outline(part_gap+gap);
        if(wells) corner_well_cut(w,d,h,oy);
    }
}
module plate_ledges(oy=0){
    for(s=[-1,1]) block(s*px*0.25,oy,-e,min(5,px/8),py+2*e,plate_lift+e);
}
module plate_deck(w,d,h){
    difference(){
        plate_surround(w,d,h);
        slot(min(thumb_width,w*0.68),0.35,h+6,d+2,4);
    }
    plate_ledges();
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
// ---- Gridfinity bins: the one-kit tray interiors on a Gridfinity floor ----
g_wall=2.7;                                               // shell thickness, up to the lip
g_p=plate_x/7;                                            // hex pitch of the plates
g_lane=tile_width+2*kit_gap;
g_cell=tile_height+2*block_gap;                           // block cell, across flats
g_fx=3*g_p+1.6; g_fy=g_p*(sqrt(3)+2/sqrt(3))+1.6;         // pocket for the 7-hex plates
g_need=mode=="tiles"?[k_run(tiles_per_lane),lanes*g_lane]:
       mode=="plates"?[plate_x+1.6,plate_y+1.6+24]:       // 12 mm of finger room front and back
       mode=="blocks"?[g_cell,2*g_cell/sqrt(3)]:
       mode=="parts"?[g_fx+3.2+40,g_fy+3.2+40]:[sx,sy];
g_auto=mode=="blocks"?[3,3]:[for(v=g_need) ceil((v+2*g_wall+0.5)/42)];
gx=grid_x>0?grid_x:g_auto[0]; gy=grid_y>0?grid_y:g_auto[1];
gw=gx*42-0.5; gl=gy*42-0.5;
g_iw=gw-2*g_wall; g_id=gl-2*g_wall;                       // inside
g_depth=mode=="tiles"?tile_height+kit_head:mode=="plates"?plate_lift+ph+part_gap:
        mode=="blocks"?block_height+0.6:mode=="parts"?parts_depth:pocket_depth;
gz=7*max(2,mode=="parts"?round((7+g_depth)/7):ceil((7+g_depth)/7));
g_n=floor((g_iw-k_run(1)+0.001)/tile_stack_pitch)+1;      // tiles per lane
g_rows=floor((g_id+0.001)/g_lane);
g_cp=g_cell+1.2;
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
module g_plates(top){
    y0=plate_y/2-10; xi=thumb_width/2+2.4;
    difference(){
        g_fill(top);
        translate([0,0,-2]) linear_extrude(99) k_comb(g_p,3,0.8);
        // Finger wells in front of and behind the plates, inside the bin walls.
        for(s=[0,1]) mirror([0,s,0]) translate([-thumb_width/2,y0,-2]) linear_extrude(99)
            offset(r=4) offset(delta=-4) square([thumb_width,g_id]);
        corner_well_cut(g_iw,g_id,top,0,1.2,xi);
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
module g_parts(top){
    t=1.6; hw=g_iw/2; hd=g_id/2;
    fx=-hw+g_fx/2+t; fy=hd-g_fy/2-t; y1=fy-g_fy/2-t;      // 7-hex plates at the back left
    x1=fx+g_fx/2+t; ym=(y1+t+hd)/2; zf=max(0,top-21);
    difference(){
        g_fill(top);
        g_pocket([-hw,-hd],[hw,y1],-1,0);                  // long front well
        translate([fx,fy,zf]) linear_extrude(99) k_comb(g_p,1,0.8);
        translate([fx,y1+4,zf]) linear_extrude(99) offset(r=4) square([thumb_width-8,16],center=true);
        g_pocket([x1,y1+t],[hw,ym-t/2],max(0,top-marble_depth),4);   // marbles
        g_pocket([x1,ym+t/2],[hw,hd],0,4);                           // small parts
    }
}
module g_check(){
    assert(grid_x>=0 && grid_y>=0 && floor(gx)==gx && floor(gy)==gy);
    assert(mode=="tiles"?g_n>=1&&g_rows>=1:mode=="loose"||(g_iw>=g_need[0]&&g_id>=g_need[1]),
        str("Bin too small for this layout. Use at least grid_x, grid_y = ",[for(v=g_need) ceil((v+2*g_wall+0.5)/42)]));
    echo("Grid XY, height units",gx,gy,gz/7);
    echo("Bin outside mm, without the stacking lip",gw,gl,gz);
    if(mode=="tiles") echo("Tiles per lane, lanes, total",g_n,g_rows,g_n*g_rows);
    if(mode=="blocks") echo("Block cells, and blocks with a third left empty for fingers",len(g_grid),len(g_grid)-floor(len(g_grid)/3));
}
module organizer(grid=false){
    if(grid) g_check();
    t=grid?g_wall:wall; z=grid?7:floor_mm;
    w=grid?gw:sx+2*t; d=grid?gl:sy+2*t;
    h=grid?gz-7:mode=="tiles"?tile_height*0.64:depth;
    iw=w-2*t; id=d-2*t;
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
                if(grid && mode=="tiles") slot(min(thumb_width,iw*0.6),0.7,h+6,d+2);
                if(!grid && mode!="loose") slot(min(thumb_width,iw*0.68),0.35,h+6,d+2,mode=="plates"?4:0);
                if(mode=="tiles" && !grid) rotate(90)
                    slot(min(tile_width*0.62,id*0.55),2,h+2,w+2);
            }
            if(mode=="tiles") { if(grid) g_tiles(top); else tile_rows(iw,id,nr,top); }
            if(mode=="plates") { if(grid) g_plates(top); else plate_deck(iw,id,top); }
            if(mode=="blocks") g_blocks();
            if(mode=="parts") g_parts(top);
            if(mode=="loose") loose_rows(iw,id,top);
        }
    }
}

// Packing envelope is for one selected layout. Loose dimensions describe
// one compartment; pockets adds lanes. Built-in holders need no second wall or
// floor, so the shell is sized to the holder's interior plus the curved corners.
holders=built_in_holders && !include_insert;
raw_x=mode=="tiles"?tx-2*part_gap:mode=="plates"?plate_x:pocket_length;
raw_y=mode=="tiles"?nr*tile_width:mode=="plates"?plate_y:pockets*pocket_width;
raw_z=mode=="tiles"?tile_height:mode=="plates"?ph:pocket_depth;
load_x=include_insert?sx+2*wall:holders?sx:raw_x;
load_y=include_insert?sy+2*wall:holders?sy+(mode=="plates"?finger_well:0):raw_y;
load_z=include_insert?floor_mm+max(depth,raw_z):raw_z+(holders&&mode=="plates"?plate_lift:0);

// The source uses 4 mm corners and 3 mm walls. Reserve clearance at the
// curved floor as well as at the straight sides for rectangular payloads.
// Native mount cleanup leaves a 0.01 mm step above the central floor.
floor_seat=0.01;
floor_margin=1.5;
// part_gap is already inside sx/sy. Built-in saddles hold tiles clear of the
// curved floor along Y, so that direction needs no extra margin.
x_gap=holders?floor_margin:case_gap+floor_margin;
y_gap=holders&&mode=="tiles"?0:x_gap;
min_half=13;
required=[max(29,load_x+2*x_gap), max(20,load_y+2*y_gap),
          max(2*min_half,load_z+lid_clearance+floor_seat)];
cavity=case_size=="manual"?custom_cavity:required;
case_rows=max(nr,floor((cavity[1]+wall+0.001)/(lane+wall)));
// Holder zone reaches 1 mm into the 3 mm shell so the two fuse into one solid.
// z=0 is the inside floor; from and to bound the height that is kept.
module in_shell(from,to){
    intersection(){
        block(0,0,from,cavity[0]+2,cavity[1]+2,to-from);
        children();
    }
}
// Holders fused into the body, ending 0.2 mm below the seam.
module body_holders(){
    bh=internalboxBottomHeightZMm; w=cavity[0]+2; d=cavity[1]; oy=finger_well/2;
    translate([boxWidthXMm/2,boxLengthYMm/2,-bh]) in_shell(-1,bh-0.2){
        if(mode=="tiles") tile_rows(w,d,case_rows,bh);
        if(mode=="loose") loose_rows(w,d,bh);
        if(mode=="plates") union(){
            difference(){
                plate_surround(w,d+2,bh,oy);
                // One finger well at the front edge, open down to the case floor.
                translate([0,oy-d/2,0]) slot(min(thumb_width,px*0.68),0.35,bh+6,d,4);
            }
            plate_ledges(oy);
        }
    }
}
// Matching lid features, starting 0.3 mm above the seam. The plate surround
// keeps the upper plates from sliding into the finger well; loose dividers
// continue so small parts stay in their own compartment.
module lid_holders(){
    bh=internalboxBottomHeightZMm; w=cavity[0]+2; d=cavity[1]; hh=cavity[2]+openingTolerance;
    translate([boxWidthXMm/2,boxLengthYMm/2,-bh]) in_shell(bh+0.3+openingTolerance,hh+1){
        if(mode=="plates") plate_surround(w,d+2,hh+1,finger_well/2,0.3,false);
        if(mode=="loose") for(i=[1:1:max(1,pockets-1)]) if(i<pockets)
            lid_divider(-d/2+i*(d+wall)/pockets-wall,w,hh+1);
    }
}
// Slightly thinner on the hinge side, so it swings clear of tall parts behind it.
module lid_divider(front,w,h){
    t=max(1.2,wall-0.6);
    block(0,front+t/2,0,w,t,h);
}
module case_bottom(){
    BoxBottom(true);
    if(holders) body_holders();
}
module case_top(){
    BoxTop(true);
    if(holders) lid_holders();
}
module case_model(){
    assert(case_gap>=0 && lid_clearance>=0 && bottom_fraction>0 && bottom_fraction<1);
    assert(cavity[0]>=required[0] && cavity[1]>=required[1] && cavity[2]>=required[2],
           str("Increase manual cavity to at least ",required," mm or use auto."));
    assert(model!="case_insert" || include_insert,"Enable include_insert for an insert and its matching case.");
    assert(model!="case_seal" || use_gasket,"Enable use_gasket for the seal and its matching body.");
    echo("Inside XYZ mm",cavity,"hinges / front latches",numberOfHinges,numberOfLatches);
    if(holders && mode=="tiles") echo("Built-in tiles per row and rows",
        floor((cavity[0]-2*floor_margin-tile_thickness-2*part_gap)/tile_stack_pitch+0.001)+1,case_rows);
    echo("M3 screws, 25 mm",numberOfHinges+2*numberOfLatches);
    center=[boxWidthXMm/2,boxLengthYMm/2,0];
    hinge_axis=[0,boxLengthYMm+rimWidthMm+hingeRadiusMm+openingTolerance,openingTolerance/2];
    latch_axis=[0,-rimWidthMm-latchSupportRadius,openingTolerance+boxTopHeightZMm*latchScrewPositionPct/100];
    if(model=="case_insert") organizer();
    else if(model=="case_body")
        translate([-center.x,-center.y,boxBottomHeightZMm]) case_bottom();
    else if(model=="case_lid")
        translate([0,0,boxTopHeightZMm+openingTolerance]) rotate([180,0,0]) translate(-center) case_top();
    else if(model=="case_latch")
        linear_extrude(latchSupportTotalWidth-2*latchSupportWidth-2*latchToloerance)
            StandardLatch2D(latchSupportTotalWidth,latchSupportWidth,latchScrewPositionPct,
                            boxTopHeightZMm,boxBottomHeightZMm,latchSupportRadius,latchToloerance);
    else if(model=="case_seal")
        translate(-center) BoxGasketSealExtrude(gasketSlotWidth-2*gasketTolerance,
            gasketSlotDepth+additionalGasketHeight,(gasketSlotDepth+additionalGasketHeight)/2);
    else if(model=="case_view" || model=="packing_view")
        translate([-center.x,-center.y,boxBottomHeightZMm]){
            color("#385d6a") BoxBottom(true);
            if(holders) color("#6f9fae") body_holders();
            if(include_insert) color("#e3b05e")
                translate([center.x,center.y,-internalboxBottomHeightZMm+floor_seat]) organizer();
            translate(hinge_axis) rotate([-opening,0,0]) translate(-hinge_axis){
                color("#537e89") case_top();
                color("#e78351") translate(latch_axis) rotate([opening>0?-65:0,0,0]) translate(-latch_axis)
                    StandardLatch(latchSupportTotalWidth,latchSupportWidth,latchScrewPositionPct,
                            boxTopHeightZMm,boxBottomHeightZMm,latchSupportRadius,latchToloerance);
            }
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
kp_need=plate_lift+ph+part_gap;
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
        translate([0,3+k_pitch*1.443,top-min(21,top-k_floor)]) linear_extrude(99) k_comb(k_pitch,1,0.8);
        translate([0,2,top-min(21,top-k_floor)]) linear_extrude(99)            // reach under the 7-hex plates
            offset(r=4) square([thumb_width-8,16],center=true);
        // Right: marbles, shallow and rounded. Left: small parts.
        for(s=[0,1]) mirror([s,0,0]) translate([0,0,s==0?max(k_floor,top-marble_depth):k_floor]) hull(){
            linear_extrude(e) k_side_pocket(5);
            translate([0,0,5]) linear_extrude(99) k_side_pocket(0);
        }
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
        for(j=[0:1]) translate([0,3+k_pitch*1.443,top-20.9+j*6]) k_plate_demo(k_pitch,1,5.5,["#8d6e63","#f3d9cf"][j]);
        if(!(k_rect && corner_wells)) color("#222") for(j=[0:14]) translate([k_pitch*1.5+12+(j%4)*6.3,11+floor(j/4)*6.3,top-marble_depth+3.2]) sphere(d=6);
        for(j=[0:4]) translate([-44+j*24,-29-(j%2)*18,k_floor+0.1]) rotate(j*60)
            color(k_col(j)) for(a=[0,1]) translate([a*k_pitch,0,0]) rotate(30){ cylinder(d=tile_height/cos(30),h=6,$fn=6); cylinder(d=9,h=8.5,$fn=6);}
    }
}
// Usable length of lane r (0..5), limited by the sloping end walls at the tile's widest point.
function k_len(r)=k_rect?k_wx:2*(k_in/cos(30)-(abs(r-2.5)*k_lane+tile_width/2)/sqrt(3))-0.6;
function k_n(r)=floor((k_len(r)-k_run(1)+0.001)/tile_stack_pitch)+1;    // whole tiles between stops
function k_x0(r)=-k_run(k_n(r))/2;                                      // start of the lane
function k_sum(v,i=0)=i<len(v)?v[i]+k_sum(v,i+1):0;
k_tiles=k_sum([for(r=[0:5]) k_n(r)]);
k_stack=concat(["base"],[for(i=[1:1:kit_lane_trays]) "lanes"],[for(i=[1:1:kit_block_trays]) "blocks"],kit_parts_tray?["parts"]:[]);
function k_height(m)=m=="base"?kh_base:m=="lanes"?kh_lanes:m=="blocks"?kh_blocks:kh_parts;
function k_z(i)=i==0?0:k_z(i-1)+k_height(k_stack[i-1])-k_seat;
module k_module(m){
    if(m=="base") k_base(); if(m=="lanes") k_lanes(); if(m=="blocks") k_blocks(); if(m=="parts") k_parts();
}
module k_view(){
    n=len(k_stack);
    for(i=[0:n-1]) translate([0,0,k_z(i)+i*kit_explode]){
        color(["#3f6b7a","#5b93a5"][i%2]) k_module(k_stack[i]);
        if(kit_contents) k_demo(k_stack[i],i);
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
    if(model=="kit_view") k_view();
    if(model=="kit_base") k_base();
    if(model=="kit_lanes") k_lanes();
    if(model=="kit_blocks") k_blocks();
    if(model=="kit_parts") k_parts();
    if(model=="kit_lid") k_lid();
    if(model=="kit_latch") k_latch();
    if(model=="kit_test") k_test();
    if(model=="kit_plate_test") k_plate_test();
}
assert(model[0]=="k" || model=="gridfinity" || (mode!="blocks" && mode!="parts"),
    "The blocks and parts layouts are for Gridfinity bins only. Choose tiles, plates or loose.");
if(model[0]=="k") kit();
else if(model=="gridfinity") organizer(true);
else if(model=="bin" || model=="tile_gauge" || model=="plate_gauge") organizer(false);
else case_model();

// ------------ Embedded RuggedBoxV1 case geometry and defaults ------------
// Case dimensions and station counts are driven by the workshop.
viewBoxClosed=true;
BoxPolygonStyle = 2; 
polyLvl = 
  BoxPolygonStyle == 1 
    ? 4
    : BoxPolygonStyle == 2 
        ? 8
        : 80;
internalBoxWidthXMm = cavity[0]; 
internalboxLengthYMm = cavity[1]; 
internalboxBottomHeightZMm = min(cavity[2]-min_half,max(min_half,cavity[2]*bottom_fraction)); 
internalBoxTopHeightZMm = cavity[2]-internalboxBottomHeightZMm; 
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
countainerWidthXSections = 1; 
numCountainerWidthXSectionsToSkip = 0; 
boxLengthYSections = 1; 
numBoxLengthYSectionsToSkip = 0; 
boxSectionSeparatorWidth = 1.2; 
numberOfHinges = internalBoxWidthXMm+2*boxWallWidthMm>=70?2:1; 
hingeTotalWidthMm = 25; 
hingeRadiusMm = 4; 
hingeOutsideWidth = 6; 
hingeCenterOffsetMm = 5; 
hingeScrewLargeRadiusMm = 1.7; 
hingeScrewSmallRadiusMm = 1.45; 
hingeToleranceMm = 0.2; 
numberOfLatches = numberOfHinges;
latchSupportTotalWidth = 25;
latchCenterOffsetMm = 5;
latchSupportWidth = 4;
latchScrewPositionPct = 50;
latchSupportRadius = 4; 
latchToloerance = 0.2; 
latchScrewLargeRadiusMm = 1.7; 
latchScrewSmallRadiusMm = 1.45; 
latchOpenerLengthMultiplier = 1.4; 
latchOpenerAngle = 10; 
latchClipCutoutAngle = 25; 
insertTolerance = 0.1; 
isFeetAdded = false;
feetwidthMm = 4; 
feetLengthMm = 10; 
feetInsertDepth = 1; 
boxGapMm = 1.5; 
additionaldistanceFromWallAfterChamferMm = 5; 
footInsertToleranceMm = 0.4; 
boxWidthXMm = internalBoxWidthXMm + (2*boxWallWidthMm);
boxLengthYMm = internalboxLengthYMm + (2*boxWallWidthMm);
boxTopHeightZMm = internalBoxTopHeightZMm + boxWallWidthMm;
boxBottomHeightZMm = internalboxBottomHeightZMm + boxWallWidthMm;

module BoxTop(isStdHinge) {
    difference() {
        union() {
            rotate([180,0,0]) translate([0,-boxLengthYMm,-openingTolerance]) 
                difference() {
                    BoxShellBase(boxTopHeightZMm);
                    if(isFeetAdded) {
                        FeetCutout(boxTopHeightZMm);
                    }
                    
                    // remove back rim ??? 
                    // TODO: Is this needed?
                    //translate([-.1,boxLengthYMm,openingTolerance-.1]) cube([boxWidthXMm+.2, rimWidthMm+.2, rimHeightMm+.2]);
                }
            BoxCircularSealExtrude(boxCircularSealRadius-openingTolerance,0.3*boxCircularSealRadius);
            translate([boxWidthXMm,0,0])
            rotate([0,0,180])
            translate([0,-boxLengthYMm,0]) // add back in the rim width
            rotate([180,0,0]) translate([0,-boxLengthYMm,-openingTolerance]) LatchMount(latchSupportTotalWidth, latchSupportWidth, latchScrewPositionPct, boxTopHeightZMm, latchSupportRadius, latchToloerance);
            
            if(isStdHinge) {
                TopStandardHinge();
            }
        };
        // TODO: Cut off anything over/under the top/bottom of the case
        translate([-(boxWidthXMm/2), -(boxLengthYMm/2), boxTopHeightZMm+openingTolerance]) cube([boxWidthXMm*2,boxLengthYMm*2, boxTopHeightZMm*10]);
        
        // TODO: Cut off anything in the inside of the case
        rotate([180,0,0]) translate([0,-boxLengthYMm,-openingTolerance]) 
            difference() {
                translate([0,0,-(boxTopHeightZMm-boxWallWidthMm-.01)]) cube([boxWidthXMm, boxLengthYMm, boxTopHeightZMm-boxWallWidthMm-.02]);
                BoxShellBase(boxTopHeightZMm, boxChamferRadiusMm*2);
            }
    }
    rotate([180,0,0]) translate([0,-boxLengthYMm,-openingTolerance]) 
        union() {
            BoxLengthXSeparators(boxSectionSeparatorWidth,boxTopHeightZMm, false);
            BoxWidthYSeparators(boxSectionSeparatorWidth,boxTopHeightZMm, true);
        }
}

module BoxBottom(isStdHinge) {
    difference() {
        union() {
            BoxShellBase(boxBottomHeightZMm);
            LatchMount(latchSupportTotalWidth, latchSupportWidth, latchScrewPositionPct, boxBottomHeightZMm, latchSupportRadius, latchToloerance);
            
            if(isStdHinge) {
                BotomStandardHinge();
            }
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
        
        // TODO: Cut off anything in the inside of the case
        difference() {
            translate([0,0,-(boxBottomHeightZMm-boxWallWidthMm-.01)]) cube([boxWidthXMm, boxLengthYMm, boxBottomHeightZMm-boxWallWidthMm-.02]);
            BoxShellBase(boxBottomHeightZMm, boxChamferRadiusMm);
        }
        if(isFeetAdded) {
            FeetCutout(boxBottomHeightZMm);
        }
    }
    
    union() {
        BoxLengthXSeparators(boxSectionSeparatorWidth,boxBottomHeightZMm, false);
        BoxWidthYSeparators(boxSectionSeparatorWidth,boxBottomHeightZMm, false);
    }
}





module FeetCutout(height) {
    translate([boxChamferRadiusMm + additionaldistanceFromWallAfterChamferMm,boxChamferRadiusMm + additionaldistanceFromWallAfterChamferMm,-(height+(feetInsertDepth+.1)-feetInsertDepth)]) rotate([0,0,0]) cube([feetwidthMm+(2*footInsertToleranceMm), feetLengthMm+(2*footInsertToleranceMm), feetInsertDepth+.1]);
    translate([boxChamferRadiusMm + additionaldistanceFromWallAfterChamferMm,boxChamferRadiusMm + additionaldistanceFromWallAfterChamferMm,-(height+(feetInsertDepth+.1)-feetInsertDepth)]) rotate([0,0,0]) cube([feetLengthMm+(2*footInsertToleranceMm), feetwidthMm+(2*footInsertToleranceMm),feetInsertDepth+.1]);

    translate([boxWidthXMm-(boxChamferRadiusMm + additionaldistanceFromWallAfterChamferMm),boxChamferRadiusMm + additionaldistanceFromWallAfterChamferMm,-(height+(feetInsertDepth+.1)-feetInsertDepth)]) rotate([0,0,90]) cube([feetwidthMm+(2*footInsertToleranceMm), feetLengthMm+(2*footInsertToleranceMm), feetInsertDepth+.1]);
    translate([boxWidthXMm-(boxChamferRadiusMm + additionaldistanceFromWallAfterChamferMm),boxChamferRadiusMm + additionaldistanceFromWallAfterChamferMm,-(height+(feetInsertDepth+.1)-feetInsertDepth)]) rotate([0,0,90]) cube([feetLengthMm+(2*footInsertToleranceMm), feetwidthMm+(2*footInsertToleranceMm),feetInsertDepth+.1]);

    translate([boxWidthXMm-(boxChamferRadiusMm + additionaldistanceFromWallAfterChamferMm),boxLengthYMm-(boxChamferRadiusMm + additionaldistanceFromWallAfterChamferMm),-(height+(feetInsertDepth+.1)-feetInsertDepth)]) rotate([0,0,180]) cube([feetwidthMm+(2*footInsertToleranceMm), feetLengthMm+(2*footInsertToleranceMm), feetInsertDepth+.1]);
    translate([boxWidthXMm-(boxChamferRadiusMm + additionaldistanceFromWallAfterChamferMm),boxLengthYMm-(boxChamferRadiusMm + additionaldistanceFromWallAfterChamferMm),-(height+(feetInsertDepth+.1)-feetInsertDepth)]) rotate([0,0,180]) cube([feetLengthMm+(2*footInsertToleranceMm), feetwidthMm+(2*footInsertToleranceMm),feetInsertDepth+.1]);

    translate([boxChamferRadiusMm + additionaldistanceFromWallAfterChamferMm,boxLengthYMm-(boxChamferRadiusMm + additionaldistanceFromWallAfterChamferMm),-(height+(feetInsertDepth+.1)-feetInsertDepth)]) rotate([0,0,270]) cube([feetwidthMm+(2*footInsertToleranceMm), feetLengthMm+(2*footInsertToleranceMm), feetInsertDepth+.1]);
    translate([boxChamferRadiusMm + additionaldistanceFromWallAfterChamferMm,boxLengthYMm-(boxChamferRadiusMm + additionaldistanceFromWallAfterChamferMm),-(height+(feetInsertDepth+.1)-feetInsertDepth)]) rotate([0,0,270]) cube([feetLengthMm+(2*footInsertToleranceMm), feetwidthMm+(2*footInsertToleranceMm),feetInsertDepth+.1]);
}

module CreateFeet() {
    if(isFeetAdded) {
        for (i =[1:4]) {
            translate([0,(-(feetLengthMm+2)*i)-10,0]) Foot();
        }
    }
}


module Foot() {
    rotate([90,0,0])
        union() {
            translate([0,0,feetwidthMm])
                linear_extrude(feetLengthMm-feetwidthMm-(footInsertToleranceMm*2))
                    polygon([[footInsertToleranceMm,0],[(footInsertToleranceMm*2),(feetInsertDepth*2)+boxGapMm],[feetwidthMm-(footInsertToleranceMm*2),(feetInsertDepth*2)+boxGapMm],[feetwidthMm-footInsertToleranceMm,0]]);
            rotate([0,90,0])
                translate([-feetwidthMm,0,feetwidthMm])
                    linear_extrude(feetLengthMm-feetwidthMm-(footInsertToleranceMm*2))
                        polygon([[footInsertToleranceMm,0],[(footInsertToleranceMm*2),(feetInsertDepth*2)+boxGapMm],[feetwidthMm-(footInsertToleranceMm*2),(feetInsertDepth*2)+boxGapMm],[feetwidthMm-footInsertToleranceMm,0]]);
            translate([feetwidthMm,0,feetwidthMm])
                rotate([0,-90,0])
                    rotate([0,-90,-90])
                        rotate_extrude(angle = -90, $fn=8) 
                            rotate([0,0,0]) 
                                polygon([[footInsertToleranceMm,0],[(footInsertToleranceMm*2),(feetInsertDepth*2)+boxGapMm],[feetwidthMm-(footInsertToleranceMm*2),(    feetInsertDepth*2)+boxGapMm],[feetwidthMm-footInsertToleranceMm,0]]);
        }
    }



module CreateBoxInserts(generateBottomInsert = true, generateTopInsert = true) {

    if(generateBottomInsert) {
        // TPU Top box insert
        translate([boxWidthXMm + 20, 0, boxBottomHeightZMm-boxWallWidthMm-insertTolerance])
            resize([boxWidthXMm-(boxWallWidthMm*2)-(insertTolerance*2),boxLengthYMm-(boxWallWidthMm*2)-(insertTolerance*2),boxBottomHeightZMm-boxWallWidthMm-insertTolerance])
                difference() {
                    translate([0,0,-(boxBottomHeightZMm-boxWallWidthMm-.01)]) cube([boxWidthXMm, boxLengthYMm, boxBottomHeightZMm-boxWallWidthMm-.02]);
                    BoxShellBase(boxBottomHeightZMm, 50);
                }
    }
    
    if(generateTopInsert) {
        // TPU Top box insert
        translate([boxWidthXMm + 20, boxLengthYMm + 20, boxTopHeightZMm-boxWallWidthMm-insertTolerance])
            resize([boxWidthXMm-(boxWallWidthMm*2)-(insertTolerance*2),boxLengthYMm-(boxWallWidthMm*2)-(insertTolerance*2),boxTopHeightZMm-boxWallWidthMm-insertTolerance])
                difference() {
                    translate([0,0,-(boxTopHeightZMm-boxWallWidthMm-.01)]) cube([boxWidthXMm, boxLengthYMm, boxTopHeightZMm-boxWallWidthMm-.02]);
                    BoxShellBase(boxTopHeightZMm, 50);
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
    
    // Old version... too hard to get the gasket in
    //translate([-boxCircularSealRadius,-boxCircularSealRadius]) polygon([[0,boxCircularSealRadius],[0.2,(boxCircularSealRadius*2)],[((boxCircularSealRadius*2)-0.2),(boxCircularSealRadius*2)],[(boxCircularSealRadius*2),boxCircularSealRadius],[((boxCircularSealRadius*2)-0.2),0],[0.2,0]]);
}


module StandardLatch(latchSupportTotalWidth, latchSupportWidth, latchScrewPositionPct, topCaseHeight, bottomCaseHeight, latchSupportRadius, latchToloerance) {
    
    latchPolyLvl = polyLvl <= 8 ? 8 : polyLvl;
    
    latchInsideWidthMm = latchSupportTotalWidth - (2*latchSupportWidth) - (2*latchToloerance);

    latchSpacing = (boxWidthXMm - (numberOfLatches*latchSupportTotalWidth)) / (numberOfLatches + 1);

   
    //StandardLatch2D(latchSupportTotalWidth, latchSupportWidth, latchScrewPositionPct, topCaseHeight, bottomCaseHeight, latchSupportRadius, latchToloerance);
                    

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
            
            if(viewBoxClosed) {
                // Generate the latches as if they are connected to the case
                translate([latchX,boxLengthYMm+latchSupportRadius,(openingTolerance)+(boxTopHeightZMm*(latchScrewPositionPct/100))]) 
                    rotate([90,0,90])
                        linear_extrude(latchInsideWidthMm)
                            StandardLatch2D(latchSupportTotalWidth, latchSupportWidth, latchScrewPositionPct, topCaseHeight, bottomCaseHeight, latchSupportRadius, latchToloerance);
            }
            else {
                // Generate the latches for printing
                translate([latchSupportRadius*4*h,boxLengthYMm+bottomCaseHeight+(topCaseHeight*2)+(latchSupportRadius*2),0])
                    linear_extrude(latchInsideWidthMm)
                        StandardLatch2D(latchSupportTotalWidth, latchSupportWidth, latchScrewPositionPct, topCaseHeight, bottomCaseHeight, latchSupportRadius, latchToloerance);
            }
        }
}


module StandardLatch2D(latchSupportTotalWidth, latchSupportWidth, latchScrewPositionPct, topCaseHeight, bottomCaseHeight, latchSupportRadius, latchToloerance) {
    latchPolyLvl = polyLvl <= 8 ? 8 : polyLvl;
    
    latchInsideWidthMm = latchSupportTotalWidth - (2*latchSupportWidth) - (2*latchToloerance);

    latchSpacing = (boxWidthXMm - (numberOfLatches*latchSupportTotalWidth)) / (numberOfLatches + 1);

    rimChamferPositionAdj = rimWidthMm * tan(67.5);
    rimChamferRadius = sqrt(rimChamferPositionAdj^2+rimChamferPositionAdj^2);
  
    //rimCutoutPositionAdj = rimChamferPositionAdj+rimHeightMm+(openingTolerance/2)+1;
    //rimCutoutRadius = sqrt(rimCutoutPositionAdj^2+rimCutoutPositionAdj^2);

    
    rimCutoutPositionAdj = rimWidthMm;
    rimCutoutRadius = (rimWidthMm*1.5)+rimHeightMm;

    difference() {
        union() {
            circle(latchSupportRadius, $fn=latchPolyLvl);
            translate([0,-(boxTopHeightZMm*(latchScrewPositionPct/100))-(boxBottomHeightZMm*(latchScrewPositionPct/100))-openingTolerance]) circle(latchSupportRadius, $fn=latchPolyLvl);
            translate([-latchSupportRadius,-(boxTopHeightZMm*(latchScrewPositionPct/100))-(boxBottomHeightZMm*(latchScrewPositionPct/100))-openingTolerance]) square([latchSupportRadius*2, (boxTopHeightZMm*(latchScrewPositionPct/100))+(boxBottomHeightZMm*(latchScrewPositionPct/100))+openingTolerance]);
         
        translate([0,-(boxTopHeightZMm*(latchScrewPositionPct/100))-(boxBottomHeightZMm*(latchScrewPositionPct/100))-openingTolerance])   
            rotate(-(90-latchOpenerAngle))
                translate([0,latchScrewLargeRadiusMm])
                    union() {
                        latchOpenerLength = (latchSupportRadius-latchScrewLargeRadiusMm)*2;
                        square([latchOpenerLength*latchOpenerLengthMultiplier,latchSupportRadius-latchScrewLargeRadiusMm]);
                        translate([latchOpenerLength*latchOpenerLengthMultiplier, (latchSupportRadius-latchScrewLargeRadiusMm)/2]) circle((latchSupportRadius-latchScrewLargeRadiusMm)/2, $fn=latchPolyLvl);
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
        circle(r = rimCutoutRadius, $fn=latchPolyLvl*2);

    }

}



module LatchMount(latchSupportTotalWidth, latchSupportWidth, latchScrewPositionPct, caseSectionHeight, latchSupportRadius, latchToloerance) {
    
    latchPolyLvl = polyLvl <= 8 ? 8 : polyLvl;
    
    latchInsideWidthMm = latchSupportTotalWidth - (2*latchSupportWidth) - (2*latchToloerance);

    latchSpacing = (boxWidthXMm - (numberOfLatches*latchSupportTotalWidth)) / (numberOfLatches + 1);


    translate([boxWidthXMm,0,0])
    rotate([0,0,180])
    translate([0,-boxLengthYMm,0]) // add back in the rim width
        for (h =[1:numberOfLatches]) { 
            
            actualLatchCenterOffsetMm = 
                h < (numberOfLatches+1)/2 
                    ? -latchCenterOffsetMm 
                    : h == (numberOfLatches+1)/2
                        ? 0
                        : latchCenterOffsetMm;
            latchMountX = (h*latchSpacing)+((h-1)*latchSupportTotalWidth)+latchSupportWidth+latchToloerance+actualLatchCenterOffsetMm;
            
            
            difference () {
                union() {
                    // Main latch cylinder
                    translate([latchMountX-(latchSupportWidth+latchToloerance),(boxLengthYMm+latchSupportRadius)+rimWidthMm,-((latchScrewPositionPct/100)*caseSectionHeight)]) rotate([0,90,0])
                        cylinder(latchSupportWidth,latchSupportRadius,latchSupportRadius, $fn=latchPolyLvl);
                    translate([latchMountX+latchInsideWidthMm+latchToloerance,(boxLengthYMm+latchSupportRadius)+rimWidthMm,-((latchScrewPositionPct/100)*caseSectionHeight)]) rotate([0,90,0])
                        cylinder(latchSupportWidth,latchSupportRadius,latchSupportRadius, $fn=latchPolyLvl);
                    

                    translate([latchMountX-latchToloerance,boxLengthYMm+(latchSupportRadius*2)+rimWidthMm,-((latchScrewPositionPct/100)*caseSectionHeight)]) rotate([90,0,-90]) linear_extrude(latchSupportWidth) square([(latchSupportRadius*2)+rimWidthMm, ((latchScrewPositionPct/100)*caseSectionHeight)]);
                    translate([latchMountX+latchInsideWidthMm+latchToloerance+latchSupportWidth,boxLengthYMm+(latchSupportRadius*2)+rimWidthMm,-((latchScrewPositionPct/100)*caseSectionHeight)]) rotate([90,0,-90]) linear_extrude(latchSupportWidth) square([(latchSupportRadius*2)+rimWidthMm, ((latchScrewPositionPct/100)*caseSectionHeight)]);
                    
                    // ribs
                    translate([latchMountX-latchToloerance,boxLengthYMm-(boxChamferRadiusMm),0]) rotate([90,0,-90]) linear_extrude(latchSupportWidth) Wall2D(boxWallWidthMm, (rimWidthMm*2), caseSectionHeight, false);
                    translate([latchMountX+latchInsideWidthMm+latchToloerance+latchSupportWidth,boxLengthYMm-(boxChamferRadiusMm),0]) rotate([90,0,-90]) linear_extrude(latchSupportWidth) Wall2D(boxWallWidthMm, (rimWidthMm*2), caseSectionHeight, false);
                    
                    // Attach the hinge to the top
                    adjustment = sqrt((latchSupportRadius^2)/2);
                    hingeConnectorHeight = sqrt(latchSupportRadius^2+latchSupportRadius^2) + (latchSupportRadius-adjustment);    
                    
                    difference() {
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
                        // TODO: fix this cutout as it doesn't work when the case is very curved!!!
                        //translate([0,boxLengthYMm-boxWallWidthMm-boxLengthYMm,-caseSectionHeight])
                        //    cube([boxWidthXMm,boxLengthYMm,caseSectionHeight]);
                    }
                };
                // Cut the screw hole out
                translate([latchMountX-((latchSupportWidth+latchToloerance)+.1),boxLengthYMm+latchSupportRadius+rimWidthMm,-((latchScrewPositionPct/100)*caseSectionHeight)]) rotate([0,90,0])
                    cylinder(latchInsideWidthMm+(latchSupportWidth*2)+(latchToloerance*2)+.2,latchScrewSmallRadiusMm,latchScrewSmallRadiusMm, $fn=100);
            }
    }
}





module BotomStandardHinge() {
    
    hingePolyLvl = polyLvl <= 8 ? 8 : polyLvl;
    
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
                        cylinder(hingeOutsideWidth,hingeRadiusMm,hingeRadiusMm, $fn=hingePolyLvl);
                    translate([hingeX+hingeInsideWidthMm+hingeToleranceMm,boxLengthYMm+hingeRadiusMm+openingTolerance,openingTolerance/2]) rotate([0,90,0])
                        cylinder(hingeOutsideWidth,hingeRadiusMm,hingeRadiusMm, $fn=hingePolyLvl);
                    
                    
                    // ribs
                    translate([hingeX-hingeToleranceMm,boxLengthYMm-(boxChamferRadiusMm+rimWidthMm),0]) rotate([90,0,-90]) linear_extrude(hingeOutsideWidth) Wall2D(boxWallWidthMm, supportRibThickness, boxBottomHeightZMm, false);
                    translate([hingeX+hingeInsideWidthMm+hingeToleranceMm+hingeOutsideWidth,boxLengthYMm-(boxChamferRadiusMm+rimWidthMm),0]) rotate([90,0,-90]) linear_extrude(hingeOutsideWidth) Wall2D(boxWallWidthMm, supportRibThickness, boxBottomHeightZMm, false);
                    
                    // Attach the hinge to the top
                    adjustment = sqrt((hingeRadiusMm^2)/2);
                    hingeConnectorHeight = sqrt(hingeRadiusMm^2+hingeRadiusMm^2) + (hingeRadiusMm-adjustment);    
                    
                    difference() {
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
                        // TODO: fix this cutout as it doesn't work when the case is very curved!!!                  
                        //ranslate([0,boxLengthYMm-boxWallWidthMm-boxLengthYMm,-boxBottomHeightZMm])
                        //   cube([boxWidthXMm,boxLengthYMm,boxBottomHeightZMm]);
                    }
                };
                // Cut the screw hole out
                translate([hingeX-((hingeOutsideWidth+hingeToleranceMm)+.1),boxLengthYMm+hingeRadiusMm+openingTolerance,openingTolerance/2]) rotate([0,90,0])
                    cylinder(hingeInsideWidthMm+(hingeOutsideWidth*2)+(hingeToleranceMm*2)+.2,hingeScrewSmallRadiusMm,hingeScrewSmallRadiusMm, $fn=100);
        }
    }
}



module TopStandardHinge() {
    
    hingePolyLvl = polyLvl <= 8 ? 8 : polyLvl;
    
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
                        cylinder(hingeInsideWidthMm,hingeRadiusMm,hingeRadiusMm, $fn=hingePolyLvl);
                      
                    // support ribs
                    translate([0,boxLengthYMm-2,openingTolerance]) rotate([180,0,0]) translate([hingeX,boxChamferRadiusMm,0]) rotate([90,0,90]) linear_extrude(hingeInsideWidthMm) Wall2D(boxWallWidthMm, supportRibThickness, boxTopHeightZMm, false);
                    
                    // Attach the hinge to the top
                    adjustment = sqrt((hingeRadiusMm^2)/2);
                    hingeConnectorHeight = sqrt(hingeRadiusMm^2+hingeRadiusMm^2) + (hingeRadiusMm-adjustment);                  
                    difference() {
                        translate([0, adjustment, -(hingeRadiusMm-adjustment)])
                            translate([hingeX,(boxLengthYMm+openingTolerance+hingeRadiusMm),hingeRadiusMm+(openingTolerance/2)])
                                rotate([-45,0,0])
                                    // TODO: calculate the langth of the attachment piece, don't just use 6 :-/
                                    translate([0,-hingeRadiusMm*6,-hingeConnectorHeight])
                                        cube([hingeInsideWidthMm, hingeRadiusMm*6, hingeConnectorHeight]);
                        // TODO: fix this cutout as it doesn't work when the case is very curved!!!
                        //translate([0,boxLengthYMm-boxWallWidthMm-boxLengthYMm,0])
                        //    cube([boxWidthXMm,boxLengthYMm,boxTopHeightZMm]);
                    }
                };
                // Cut the screw hole out
                translate([hingeX-.1,boxLengthYMm+hingeRadiusMm+openingTolerance,openingTolerance/2]) rotate([0,90,0])
                    cylinder(hingeInsideWidthMm+.2,hingeScrewLargeRadiusMm,hingeScrewLargeRadiusMm, $fn=100);
        }
    }
}






module BoxLengthXSeparators(separatorWidth, height, isSkipFromEnd) {
    
    skipFromBegining = isSkipFromEnd ? 0 : numCountainerWidthXSectionsToSkip;
    skipFromEnd = isSkipFromEnd ? numCountainerWidthXSectionsToSkip : 0;
    
    if(countainerWidthXSections > 1) {
        for (y =[1+skipFromBegining:(countainerWidthXSections-1-skipFromEnd)]) {
            translate([(((boxWidthXMm-(2*boxWallWidthMm))/countainerWidthXSections)*y)+(boxWallWidthMm-(separatorWidth/2)),boxWallWidthMm,-(height-boxWallWidthMm)]) 
                BoxInsert(boxLengthYMm, height, separatorWidth);
        }
    }
    
}

module BoxWidthYSeparators(separatorWidth, height, isSkipFromEnd) {
    
    skipFromBegining = isSkipFromEnd ? 0 : numBoxLengthYSectionsToSkip;
    skipFromEnd = isSkipFromEnd ? numBoxLengthYSectionsToSkip : 0;
    
    if(boxLengthYSections > 1) {
        for (y =[1+skipFromBegining:(boxLengthYSections-1-skipFromEnd)]) {
            translate([boxWallWidthMm,separatorWidth+(((boxLengthYMm-(2*boxWallWidthMm))/boxLengthYSections)*y)+(boxWallWidthMm-(separatorWidth/2)),-(height-boxWallWidthMm)])
                rotate([0,0,-90])
                    BoxInsert(boxWidthXMm, height, separatorWidth);
        }
    }
    
}


module BoxInsert(width, height, separatorWidth) {
//translate([boxWidthXMm/2, boxWallWidthMm, -(boxBottomHeightZMm-boxWallWidthMm)])
    difference() {
        cube([separatorWidth,width-(2*boxWallWidthMm), height-boxWallWidthMm]);
        translate([-0.1,(boxChamferRadiusMm-boxWallWidthMm),height-boxWallWidthMm]) rotate([90,0,90]) linear_extrude(separatorWidth+0.2) Wall2D(boxWallWidthMm, boxChamferRadiusMm, height, false, false);
        translate([separatorWidth+0.1,width-(2*boxWallWidthMm),0]) rotate([0,0,180]) translate([0,(boxChamferRadiusMm-boxWallWidthMm),height-boxWallWidthMm]) rotate([90,0,90]) linear_extrude(separatorWidth+0.2) Wall2D(boxWallWidthMm, boxChamferRadiusMm, height, false, false);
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
    
    //floorAddition = sqrt(floorChamferRadius^2 - boxChamferRadiusMm^2);
    //floorAddition = boxChamferRadiusMm/2;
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
                        rimChamferPositionAdj = rimWidthMm * tan(67.5);
                        rimChamferRadius = sqrt(rimChamferPositionAdj^2+rimChamferPositionAdj^2);
                        
                        
                        difference() {
                            // 45 degree angle chamfer
                            translate([0,-rimHeightMm]) circle(r = rimWidthMm, $fn=4);
                            translate([-rimWidthMm-.1,-rimHeightMm]) square([(rimWidthMm*2)+.2, rimWidthMm+.1]);
                            translate([0,-rimHeightMm-rimWidthMm-.1]) square([(rimWidthMm*2)+.2, (rimWidthMm*2)+.2]);
                            
                            // This is the chamfer that allows the poly level to change.  No longer used... didn't like it
                            //translate([rimChamferPositionAdj,-rimHeightMm]) circle(r = rimChamferRadius, $fn=polyLvl*2);
                            //translate([rimChamferPositionAdj-rimChamferRadius-.1,-0]) square([(rimChamferRadius*2)+.2, rimChamferRadius+.1]);
                            //translate([0,-(rimChamferRadius*2)-.2]) square([(rimChamferRadius*2)+.2, (rimChamferRadius*2)+.2]);
                        }
                        
                        translate([-rimWidthMm,-rimHeightMm]) square([rimWidthMm,rimHeightMm]);
                    }

                    translate([0,-height + boxChamferRadiusMm]) square([wallThickness, height - boxChamferRadiusMm]);

                    //translate([boxChamferRadiusMm-floorAddition, -height]) square([floorAddition, wallThickness]);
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
        
        // NOT sure what this was for :-/
        //translate([(-wallThickness-additionalWallThickness)+chamferTrimAdj,-height]) square([(wallThickness+additionalWallThickness)-chamferTrimAdj, wallThickness]);
        
        // If we are rotating, we need to cut off any execess floor or wall on the other side of the y axis
        if(isForRotation) {
            translate([0,-(height*2)]) square([wallThickness*20, (height*2)+.2]);
        }
    }
}