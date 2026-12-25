// GraviTrax full-size storage kit | OpenSCAD 2021.01+ | millimetres
// Stackable latched trays plus an upright dock for baseplates. Same latch and stacking joint as
// the MICRO one-kit stack, but the footprint is larger, so the two kits do not stack together.
// Each tray can also be made as a standalone hinged case with a handle: see the case outputs.
// Case shell, hinges and latches come from the user-supplied RuggedBoxV1.scad, embedded below.
// F5 previews the assembly. To export a part: choose it under Output, F6, then File > Export.
// Sizes marked "estimate" have not been measured on real parts. Print the fit test first.

/* [Printer] */
// Sets the footprint of every tray. Print one whole stack in one size: sizes do not stack together.
printer="standard"; // [standard:Standard - 256 mm bed,large:Large - 300 mm bed,compact:Compact - 220 mm bed]

/* [Output] */
model="view"; // [view:Stacking kit - preview,case_view:Standalone case - preview,case_body:Standalone case - body,case_lid:Standalone case - lid,case_latch:Standalone case - latch (print two),case_handle:Standalone case - handle,rails:Rails tray,stones:Height tiles tray,tiles:Track tiles tray,action:Action tiles tray,parts:Loose parts tray,lid:Lid,latch:Latch,divider_tile:Divider for track tile lanes,divider_stone:Divider for height tile lanes,dock_left:Baseplate dock - left half,dock_right:Baseplate dock - right half,dock_whole:Baseplate dock - one piece (large printer),fit_test:Fit test - tile and height tile and rail,joint_test:Joint test slice - print two]

/* [Standalone case] */
// Which parts the case outputs hold. Use the same choice for the body, lid and latch.
case_for="tiles"; // [rails:Rails and marbles,tiles:Track tiles,stones:Height tiles,action:Action tiles,parts:Loose parts]
case_handle_on=true;
// Lid angle in the case preview. Zero shows it closed. This preview takes a little while to draw.
opening=105; // [0:1:110]
// Swing of the handle in the preview: 0 folded up, 90 carrying.
handle_angle=60; // [0:5:180]

/* [What you own] */
// Sets how many trays the preview shows and the print list in the console.
starter_sets=2; // [0:10]
// The Trax expansion adds rails, curves and height tiles.
trax_sets=0; // [0:10]
// Anything beyond those sets, including custom printed parts.
extra_track_tiles=0;
// Large height tiles. Count a custom 30 mm one as three.
extra_height_large=0;
extra_height_small=0;
extra_action_tiles=0;
extra_rails_short=0;
extra_rails_medium=0;
extra_rails_long=0;
extra_baseplates=0;
extra_clear_levels=0;
// Open trays for loose or oddly shaped pieces.
parts_trays=0; // [0:4]
// Split the trays into this many separate stacks, each with its own lid.
stacks=1; // [1:4]

/* [Preview] */
// Gap between trays. Zero shows the stack closed and latched.
explode=55; // [0:5:100]
show_contents=true;
show_dock=true;
labels=true;

/* [Track tiles - stored on edge, point down] */
// Between opposite flat sides.
tile_across=60;
// Body thickness, without the connector underneath.
tile_body=10;
// Length each tile adds to a face-to-face row, connector included. Estimate.
tile_pitch=13.5;

/* [Height tiles - stored on edge, point down] */
// Between opposite flat sides. Estimate.
stone_across=46;
// Length each large tile adds to a row, and each small one.
stone_large=10;
stone_small=5;
// How far the connector sticks out below one tile.
stone_stub=3.5;

/* [Rails - filed on edge, one per slot] */
rail_long=192;
rail_medium=134;
rail_short=73;
// Width of a rail lying flat. It becomes the height when filed on edge. Estimate.
rail_width=17;
// Full height of a rail lying flat, including the hooks at its ends. Estimate.
rail_height=10;
// Auto shares the slots out in the proportions of a Starter Set.
rail_rows="auto"; // [auto:Automatic,custom:Use the row counts below]
rows_long_custom=3; // [0:20]
rows_medium_custom=6; // [0:20]
// Rows for custom rails longer than the long one, and their length.
rows_xl=0; // [0:20]
rail_xl=252;
// Press-down depth under one end. Pushing there tips the other end up. Zero removes it.
rail_tip=4; // [0:0.5:8]

/* [Action and loose parts] */
// Tallest action tile.
action_height=42; // [20:1:80]
parts_depth=40; // [20:1:80]

/* [Baseplate dock] */
// How many one dock holds. The print list says how many docks you need.
base_plates=8; // [1:12]
clear_levels=4; // [0:6]
// Thickness of one cardboard plate, and of one clear level with its rim. Both estimates.
plate_thickness=4;
level_thickness=12;
// Longest edge of a plate. The two-part dock is this long. The one-piece dock is 290 mm.
plate_width=316;

/* [Lid] */
// Tile sockets turn the closed stack into a raised building spot.
lid_top="flat"; // [flat:Plain flat,sockets:Tile sockets]
// Hexagonal hole that the connector under a tile drops into, across flats. Estimate.
socket_across=35.6;

/* [Fit] */
// Clearance on each side of a part.
gap=0.4; // [0.2:0.1:0.8]
// End play of a full row.
row_slack=1.5; // [0.5:0.5:5]
// Stacking tray latch: space between the hook and its bolt. Lower gives a firmer snap. 0.12 was
// too loose in the MICRO test print, because the latch also has 0.2 of play on its pivot bolt.
latch_fit=-0.18; // [-0.3:0.02:0.4]
// Two per side suits these larger trays. One saves half the bolts.
latches_per_side=2; // [1,2]

/* [Hidden] */
$fn=32; e=0.015;
fl=2; wall=3; seat=2.2;
t30=tan(30);
// ---- inside footprint: long rail by three tile lanes ----
lane_wall=3;
t_lane=tile_across+2*gap;
// Widths come from what fits side by side: compact takes one long rail, standard three short
// rails or five height tile lanes, large two medium rails or a long and a short one.
r_play=2;                                   // end play, so a rail can tip without binding
r_div=2.4;
ls=rail_short+r_play; lm=rail_medium+r_play; ll=rail_long+r_play; lxl=rail_xl+r_play;
stone_w=stone_across+2*gap;
in_case=len(model)>4 && model[0]=="c" && model[1]=="a";
lanes=printer=="large"?4:3;
in_x=printer=="large"?max(2*lm+r_div,ll+r_div+ls,20*tile_pitch+row_slack)
    :printer=="standard"?max(ll,3*ls+2*r_div,17*tile_pitch+row_slack,5*stone_w+4*(in_case?1.6:2))
    :max(ll,14*tile_pitch+row_slack);
in_y=lanes*t_lane+(lanes-1)*lane_wall;
bed=printer=="large"?300:printer=="standard"?256:220;
hx=in_x/2; hy=in_y/2;
// ---- track tile lanes run along X, height tile lanes whichever way holds more ----
t_n=floor((in_x-row_slack)/tile_pitch+0.001);
t_run=t_n*tile_pitch+row_slack;
t_tall=tile_across/cos(30);
s_lane=stone_w;
function s_fit(w)=floor((w+1.6)/(s_lane+1.6));
function s_per(l)=floor((l-row_slack-stone_stub)/stone_large+0.001);
s_alongx=s_fit(in_y)*s_per(in_x)>s_fit(in_x)*s_per(in_y);
s_l=s_alongx?in_x:in_y; s_w=s_alongx?in_y:in_x;
s_lanes=s_fit(s_w); s_n=s_per(s_l);
s_wall=s_lanes>1?(s_w-s_lanes*s_lane)/(s_lanes-1):0;
s_tall=stone_across/cos(30);
s_notch=2*stone_large;
// ---- rails ----
rib=1.6; r_slot=rail_height+2*gap; r_pitch=r_slot+rib;
r_rows=floor((in_y+rib)/r_pitch);
r_auto=printer=="large"?[7,7]:printer=="standard"?[4,8]:[3,6];
rows_long=rail_rows=="auto"?min(r_auto[0],max(0,r_rows-rows_xl)):rows_long_custom;
rows_medium=rail_rows=="auto"?min(r_auto[1],max(0,r_rows-rows_xl-rows_long)):rows_medium_custom;
rows_short=max(0,r_rows-rows_xl-rows_long-rows_medium);
r_y0=-(r_rows*r_pitch-rib)/2;               // front edge of slot 0
// Slots in one row of each group, left to right. Short rails fill the space beside longer ones.
function fits(l,w)=floor((w+r_div+0.001)/(l+r_div));
function rest(l,n)=in_x-n*(l+r_div);
function row_of(l)=let(n=fits(l,in_x),m=max(0,fits(ls,rest(l,n)))) concat([for(i=[1:1:n]) l],l==ls?[]:[for(i=[1:1:m]) ls]);
// Groups: slot lengths, first row, number of rows.
groups=[for(g=[[row_of(lxl),0,rows_xl],[row_of(ll),rows_xl,rows_long],[row_of(lm),rows_xl+rows_long,rows_medium],
    [row_of(ls),rows_xl+rows_long+rows_medium,rows_short]]) if(g[2]>0) g];
function x_of(v,i)=i==0?-hx:x_of(v,i-1)+v[i-1]+r_div;
function well_x(v)=x_of(v,len(v));          // where the space beside the slots starts
function has_well(g)=g[2]>1 && hx-well_x(g[0])>=20;
function vsum(v,i=0)=i<len(v)?v[i]+vsum(v,i+1):0;
function cap(l)=vsum([for(g=groups) g[2]*len([for(q=g[0]) if(q==l) 1])]);
// ---- tray heights ----
function h_of(content)=fl+max(content,18.5)+0.6+seat;
h_rails=h_of(rail_tip+rail_width);
h_stones=h_of(s_tall); h_tiles=h_of(t_tall);
h_action=h_of(action_height); h_parts=h_of(parts_depth); h_lid=12;
// ---- latch station, two M3 x 25 screws as on the MICRO kit ----
bw=25; cw=17; ear=3.4; m3=1.5; m3_tap=1.45; m3_free=1.7;
pu=3.9; pz=6; sz=6.4; pd=pz-seat+sz;
lx=latches_per_side==1?[0]:[-in_x*0.3,in_x*0.3];
// ---- action cells ----
a_cell=tile_across+2*gap+0.4; a_p=a_cell+1.8;
// Staggered rows of cells. Every row is full if half a cell of shift fits, else every second row has one less.
a_nx=floor((in_x-a_cell)/a_p)+1; a_ny=floor((in_y-a_cell/cos(30))/(a_p*sqrt(3)/2))+1;
a_full=(a_nx-0.5)*a_p+a_cell<=in_x;
a_pos=[for(j=[0:a_ny-1],i=[0:a_nx-1-(j%2==1&&!a_full?1:0)])
    [(i-(a_nx-1)/2+(j%2==1?0.5:0)-(a_full?0.25:0))*a_p,(j-(a_ny-1)/2)*a_p*sqrt(3)/2]];
// ---- counts ----
own=[40*starter_sets+16*trax_sets+extra_height_large,12*starter_sets+8*trax_sets+extra_height_small,
     32*starter_sets+8*trax_sets+extra_track_tiles,9*starter_sets+3*trax_sets+extra_rails_short,
     6*starter_sets+2*trax_sets+extra_rails_medium,3*starter_sets+trax_sets+extra_rails_long];
own_action=3*starter_sets+extra_action_tiles;   // launcher, cannon and finish in each Starter Set
own_plates=4*starter_sets+extra_baseplates; own_levels=2*starter_sets+extra_clear_levels;
cap_rails=[cap(ls),cap(lm),cap(ll)];
function need(n,c)=n<=0?0:c>0?ceil(n/c):0;
n_rails=max(need(own[3],cap_rails[0]),need(own[4],cap_rails[1]),need(own[5],cap_rails[2]));
// Rows of mixed sizes lose the connector and up to one divider notch per change of size.
s_used=own[0]*stone_large+own[1]*stone_small+(own[1]>0?stone_stub+s_notch:0);
n_stones=need(s_used,s_lanes*s_n*stone_large);
n_tiles=need(own[2],lanes*t_n);
n_action=need(own_action,len(a_pos));
n_docks=max(need(own_plates,base_plates),need(own_levels,clear_levels));
function rep(n,m)=[for(i=[1:1:n]) m];
all_trays=concat(rep(n_rails,"rails"),rep(n_tiles,"tiles"),rep(n_stones,"stones"),rep(n_action,"action"),rep(parts_trays,"parts"));
// Trays are dealt out in turn, so each stack gets a mix, with the shallow ones lowest.
n_stacks=min(stacks,max(1,len(all_trays)));
function stack_of(k)=[for(i=[0:1:len(all_trays)-1]) if(i%n_stacks==k) all_trays[i]];
function h_tray(m)=m=="rails"?h_rails:m=="stones"?h_stones:m=="tiles"?h_tiles:m=="action"?h_action:h_parts;
function z_of(v,i)=i==0?0:z_of(v,i-1)+h_tray(v[i-1])-seat;
function closed_h(v)=z_of(v,len(v)-1)+h_tray(v[len(v)-1])-seat+h_lid;

// ================= shell and joint =================
// Rounded rectangle, g outside the inner wall face.
module rrect(g){ r=1+g; offset(r=r) square([in_x+2*g-2*r,in_y+2*g-2*r],center=true); }
module layer(z,g) translate([0,0,z]) linear_extrude(e) rrect(g);
module xprism(l,pts) translate([-l/2,0,0]) rotate([90,0,90]) linear_extrude(l) polygon(pts);
module stations() for(s=[0,180],x=lx) rotate(s) translate([x,hy+wall,0]) children();
module outer(h,name="",lid=false){
    top=lid?h:h-seat-0.3; bo=pu+ear;
    difference(){
        union(){
            hull(){ layer(0,0); layer(3,wall); layer(h-e,wall); }
            stations() for(x=[-1,1]) translate([x*(bw+cw)/4,0,0]) xprism((bw-cw)/2,
                [[0.3,0],[bo-1,0],[bo,1],[bo,top-2],[bo-2,top],[-0.5,top],[-0.5,3.2],[0.3,3.2]]);
        }
        stations() for(z=lid?[pz]:[pz,h-sz]) translate([-bw/2-1,pu,z]) rotate([0,90,0]) cylinder(r=m3_tap,h=bw+2);
        if(labels && name!="") for(s=[90,270]) rotate(s) translate([0,-hx-wall+0.6,h/2+0.5])
            rotate([90,0,0]) linear_extrude(2) text(name,size=min(12,h*0.36),halign="center",valign="center");
    }
}
// Children are the solid features left standing inside the tray.
module tray(h,name) if(in_case) case_shell() children(); else difference(){
    outer(h,name);
    hull(){ layer(h-seat,0); layer(h,wall-0.8); layer(h+1,wall-0.8); }
    difference(){ translate([0,0,fl]) linear_extrude(h) rrect(0); children(); }
}
module fill(z) translate([0,0,-1]) linear_extrude(z+1) square([in_x+4,in_y+4],center=true);

// ================= trays =================
// V-bottom lanes along X for hexagons standing on a point. Everything around them is solid.
// Notches reach the floor, so a flat divider stands up to its flanks in plastic.
module v_cut(l,w) translate([0,0,fl]) xprism(l,[[0,0],[w/2,w/2*t30],[w/2,200],[-w/2,200],[-w/2,w/2*t30]]);
module notches(l,w,p) for(x=[-l/2+p:p:l/2-p/2]) translate([x-1.4,-w/2,fl]) cube([2.8,w,200]);
module tiles_tray() tray(h_tiles,"TRACK TILES") difference(){
    fill(fl+t_tall/2);
    for(i=[0:lanes-1]) translate([0,(i-(lanes-1)/2)*(t_lane+lane_wall),0]){ v_cut(t_run,t_lane); notches(t_run,t_lane,tile_pitch); }
}
// Puts a lane that runs along X into place in the height tile tray.
module s_place(i) rotate(s_alongx?0:90) translate([0,(i-(s_lanes-1)/2)*(s_lane+s_wall),0]) children();
module stones_tray() tray(h_stones,"HEIGHT TILES") difference(){
    fill(fl+s_tall/2);
    for(i=[0:s_lanes-1]) s_place(i){ v_cut(s_l,s_lane); notches(s_l,s_lane,s_notch); }
}
module divider(w,tall){
    c=w*0.16;
    linear_extrude(2.4) difference(){
        translate([-w/2+0.3,0.2]) polygon([[0,0],[w-0.6,0],[w-0.6,tall-c],[w-0.6-c,tall],[c,tall],[0,tall-c]]);
        translate([0,tall-9]) circle(6);
    }
}
// Rails stand on their long edge, one per slot. Under one end the floor drops by rail_tip.
module rail_cut(x,len,row,rows,tip) for(j=[row:1:row+rows-1]) translate([x,r_y0+j*r_pitch,0]){
    translate([0,0,fl+rail_tip]) cube([len,r_slot,200]);
    if(rail_tip>0) translate([0,0,fl]) cube([tip,r_slot,200]);
}
module rail_open(x,len,row,rows) if(rows>0) translate([x,r_y0+row*r_pitch,fl+rail_tip+rail_width*0.45])
    cube([len,rows*r_pitch-rib,200]);
module well(x0,x1,y0,y1,z,top) hull(){
    translate([x0+5,y0+5,z]) cube([x1-x0-10,y1-y0-10,e]);
    translate([x0,y0,z+5]) cube([x1-x0,y1-y0,top]);
}
module rails_tray(){
    top=in_case?300:h_rails-seat-0.4;
    tray(h_rails,"RAILS") difference(){
        fill(top);
        for(g=groups,i=[0:len(g[0])-1]) let(x=x_of(g[0],i),l=g[0][i]){
            rail_cut(x,l,g[1],g[2],l==ls?20:25);
            rail_open(x,l,g[1],g[2]);
        }
        // Ribs between the groups drop to the same height wherever no well stands behind them.
        if(len(groups)>1) for(k=[1:len(groups)-1]) translate([-hx,r_y0+groups[k][1]*r_pitch-rib-e,fl+rail_tip+rail_width*0.45])
            cube([min(in_x,min([for(g=[groups[k-1],groups[k]]) has_well(g)?well_x(g[0])-r_div+hx:in_x])),rib+2*e,200]);
        // Closed wells beside the rails hold marbles and inserts.
        for(g=groups) if(has_well(g)) well(well_x(g[0]),hx,r_y0+g[1]*r_pitch+(g[1]>0?0.8:-rib),
            g[1]+g[2]>=r_rows?hy:r_y0+(g[1]+g[2])*r_pitch-rib-0.8,fl,400);
    }
}
module hexagon(w) rotate(30) circle(r=w/sqrt(3),$fn=6);
module action_tray() tray(h_action,"ACTION") difference(){
    fill(fl+14);
    for(p=a_pos) translate([p[0],p[1],fl]) linear_extrude(200) hexagon(a_cell);
    // Wherever a wide gap is left at the edges, open it up for small pieces.
    translate([0,0,fl]) linear_extrude(200,convexity=10) offset(r=6) offset(delta=-6) difference(){
        square([in_x,in_y],center=true);
        for(p=a_pos) translate(p) hexagon(a_cell+3.6);
    }
}
module parts_tray(){
    top=in_case?300:h_parts-seat-0.4; w=2.4; y1=-hy+in_y*0.36;
    tray(h_parts,"PARTS") difference(){
        fill(top);
        well(-hx,hx,-hy,y1,fl,400);
        for(s=[0,1]) mirror([s,0,0]) well(w/2,hx,y1+w,hy,fl,400);
    }
}
module lid() difference(){
    outer(h_lid,"",true);
    if(lid_top=="sockets") for(y=[-1:1],x=y==0?[-0.5,0.5]:[-1:1])
        translate([x*tile_across,y*tile_across*sqrt(3)/2,h_lid-4.5]) linear_extrude(99) hexagon(socket_across);
}

// ================= latch =================
module latch2d(){
    ri=pd+m3+latch_fit; ro=ri+2.2; w0=m3+0.5; rb=ri+0.4; w1=w0+2.6;
    a=acos((rb*rb+pd*pd-pow(m3+0.9,2))/(2*rb*pd));      // end bump sits 0.1 clear of the bolt
    difference(){
        union(){
            hull(){ circle(ear); translate([w0,-3.5]) square([2.6,3.5]); }
            translate([w0,-ri-0.6]) square([2.6,ri-1]);
            intersection(){
                difference(){ circle(ro,$fn=120); circle(ri,$fn=120); }
                polygon([[0,0],[-tan(a+3)*20,-20],[w1,-20],[w1,0]]);
            }
            rotate(-a) translate([0,-rb]) circle(0.8);
            hull(){ translate([w1-1.2,-ri-0.7]) circle(1.2); translate([w1+2.4,-ri-5]) circle(1.2); }
        }
        circle(m3_free,$fn=48);
    }
}
module latch() linear_extrude(cw-0.4) latch2d();
module latches(a=0) stations() translate([-(cw-0.4)/2,pu,pz]) rotate([90,0,90]) rotate(a) latch();
module bolts(z) color("#c9ced2") stations() translate([-bw/2,pu,z]) rotate([0,90,0]){
    cylinder(r=m3,h=25); translate([0,0,-2]) cylinder(r=2.75,h=2); }

// ================= baseplate dock =================
// Plates and clear levels stand on edge like records. The walls are thick wedges, not tabs.
d_h=62; d_base=5; d_foot=14; d_wb=11; d_wt=5;
d_b1=base_plates*plate_thickness+2; d_b2=clear_levels>0?clear_levels*level_thickness+2:0;
d_walls=clear_levels>0?3:2;
d_dep=2*d_foot+d_walls*d_wb+d_b1+d_b2;
module dock_wall(y) translate([y,0]) polygon([[0,0],[d_wb,0],[(d_wb+d_wt)/2,d_h],[(d_wb-d_wt)/2,d_h]]);
module dock_section() translate([-d_dep/2,0]){
    square([d_dep,d_base]);
    dock_wall(d_foot); dock_wall(d_foot+d_wb+d_b1);
    if(clear_levels>0) dock_wall(d_foot+2*d_wb+d_b1+d_b2);
}
module dovetail(g) for(y=[-d_dep*0.28,d_dep*0.28]) translate([0,y,-(g>0?1:0)]) linear_extrude(d_base+(g>0?1.3:0))
    polygon([[-1,-6-g],[0,-6-g],[9+g,-10-g],[9+g,10+g],[0,6+g],[-1,6+g]]);
dock_one=min(290,plate_width);
module dock_whole() rotate([90,0,90]) linear_extrude(dock_one,center=true,convexity=8) dock_section();
module dock(right){
    l=plate_width/2;
    if(right) difference(){
        translate([l/2,0,0]) rotate([90,0,90]) linear_extrude(l,center=true,convexity=8) dock_section();
        dovetail(0.25);
    } else union(){
        translate([-l/2,0,0]) rotate([90,0,90]) linear_extrude(l,center=true,convexity=8) dock_section();
        dovetail(0);
    }
}

// ================= test prints =================
module fit_test(){
    // Track tile cradle, height tile cradle and three rail slots, each a short slice.
    translate([0,-t_lane/2-3,0]) difference(){
        translate([-9,-t_lane/2-2.5,0]) cube([18,t_lane+5,fl+22]); v_cut(40,t_lane); }
    translate([0,s_lane/2+1,0]) difference(){
        translate([-9,-s_lane/2-2.5,0]) cube([18,s_lane+5,fl+20]); v_cut(40,s_lane); }
    translate([-9,s_lane+3,0]) difference(){
        cube([18,3*r_pitch+2.4,fl+9]);
        for(j=[0:2]) translate([-1,2+j*r_pitch,fl]) cube([40,r_slot,50]);
    }
}
// ================= standalone case =================
// The RuggedBox shell with the tray's own holders built into the body. The seam is at z=0.
// Body and lid inside heights. The latch mounts need at least 13 mm in each half.
c_need=case_for=="rails"?rail_tip+rail_width:case_for=="tiles"?t_tall:case_for=="stones"?s_tall:case_for=="action"?action_height:parts_depth;
c_bh=max(13,case_for=="rails"?c_need+0.4:case_for=="tiles"?t_tall/2+5.4:case_for=="stones"?s_tall/2+5.4:case_for=="action"?22:parts_depth-12);
c_th=case_for=="rails"?13:max(13,c_need+1-c_bh);
c_names=[["rails","RAILS"],["tiles","TRACK TILES"],["stones","HEIGHT TILES"],["action","ACTION"],["parts","PARTS"]];
c_name=[for(n=c_names) if(n[0]==case_for) n[1]][0];
c_w=in_x+6; c_l=in_y+6;
c_station=c_w*0.36;                         // hinges and latches, out from the middle
c_lug=min(55,c_station-26);                 // handle mounts, between the latches
function c_off(at)=(c_w-50)/3+12.5-c_w/2+at;
module c_center() translate([-c_w/2,-c_l/2,0]) children();
module c_space(z0,z1) translate([0,0,z0]) linear_extrude(z1-z0) rrect(0);
// Body or lid, carved so that only the holders stay. Rims are relieved where the knuckles swing past.
module case_shell(){
    if($c_part=="lid") difference(){
        union(){ c_center() BoxTop(true);
            translate([0,0,0.3]) linear_extrude(c_th+1) square([in_x+1,in_y+1],center=true); }
        if(case_for!="rails") difference(){ c_space(-1,c_th+openingTolerance); translate([0,0,-c_bh-fl]) children(); }
        else c_space(-1,0.3);
        for(q=[[-12.8,-6.1],[6.1,12.8]]) c_relief(q);
        if(labels) translate([0,0,c_th+3+openingTolerance-0.6]) linear_extrude(2) text(c_name,size=16,halign="center",valign="center");
    }
    else difference(){
        union(){ c_center(){ BoxBottom(true);
                if(case_handle_on) difference(){
                    LatchMount(latchSupportTotalWidth,latchSupportWidth,latchScrewPositionPct,boxBottomHeightZMm,latchSupportRadius,latchToloerance,c_off(c_lug));
                    translate([-10,-50,-boxBottomHeightZMm-100]) cube([c_w+20,c_l+100,100]);
                } }
            translate([0,0,-c_bh-1]) linear_extrude(c_bh+0.8) square([in_x+1,in_y+1],center=true); }
        difference(){ c_space(-c_bh,5); translate([0,0,-c_bh-fl]) children(); }
        c_relief([-6.6,6.6]);
        // The handle mounts cross the seal groove, so cut it again.
        c_center() BoxCircularSealExtrude(boxCircularSealRadius,0.3*boxCircularSealRadius);
    }
}
// Trims only the rim and wall face, never the knuckles, which start behind the rim.
module c_relief(q) intersection(){
    for(m=[-1,1]) translate([m*c_station+q[0],c_l/2+rimWidthMm+hingeRadiusMm+openingTolerance,openingTolerance/2]) rotate([0,90,0]) cylinder(r=c_rel,h=q[1]-q[0],$fn=64);
    translate([-c_w,c_l/2-2.2,-50]) cube([2*c_w,2.2+rimWidthMm+0.05,100]);
}
c_rel=5;
c_grip=42;
// Printed flat. The bolt axis is at y=0, 4 mm above the bed.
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
        for(m=[-1,1]) translate([m*x-w,0,4]) rotate([0,90,0]) cylinder(r=m3_free,h=2*w);
    }
}
// Drawn solid even in the quick preview, which cannot handle this many cuts.
module case_part(p) { $c_part=p; render(convexity=10) part(case_for); }
module case_latch_flat() linear_extrude(latchSupportTotalWidth-2*latchSupportWidth-2*latchToloerance)
    StandardLatch2D(latchSupportTotalWidth,latchSupportWidth,latchScrewPositionPct,boxTopHeightZMm,boxBottomHeightZMm,latchSupportRadius,latchToloerance);
module case_model(){
    c_front=-c_l/2-rimWidthMm-latchSupportRadius;
    c_axis=[0,c_l/2+rimWidthMm+hingeRadiusMm+openingTolerance,openingTolerance/2];
    if(model=="case_body") translate([0,0,boxBottomHeightZMm]) case_part("body");
    if(model=="case_lid") translate([0,0,boxTopHeightZMm+openingTolerance]) rotate([180,0,0]) case_part("lid");
    if(model=="case_latch") case_latch_flat();
    if(model=="case_handle") case_handle();
    if(model=="case_view"){
        color("#4f8496") case_part("body");
        if(show_contents) translate([0,0,-c_bh-fl]) contents(case_for);
        translate(c_axis) rotate([-opening,0,0]) translate(-c_axis){
            color("#3f6b7a") case_part("lid");
            q=[0,c_front,openingTolerance+boxTopHeightZMm*latchScrewPositionPct/100];
            color("#e78351") translate(q) rotate([opening>0?-65:0,0,0]) translate(-q) c_center()
                StandardLatch(latchSupportTotalWidth,latchSupportWidth,latchScrewPositionPct,boxTopHeightZMm,boxBottomHeightZMm,latchSupportRadius,latchToloerance);
        }
        if(case_handle_on) color("#e78351") translate([0,c_front,-boxBottomHeightZMm*latchScrewPositionPct/100])
            rotate([90+handle_angle,0,0]) translate([0,0,-4]) case_handle();
    }
}
module joint_test() intersection(){ rails_tray(); translate([lx[0]-21,hy-22,-1]) cube([42,60,99]); }

// ================= preview contents =================
function col(i)=["#e5484d","#f0883e","#f2c94c","#6fcf97","#2f9e5b","#4a90d9"][i%6];
module d_hex(w,t) rotate([90,0,90]) linear_extrude(t) circle(r=w/sqrt(3)-0.05,$fn=6);
// Hexagon standing on its point along X, with its connector.
module d_disc(w,t,stub) translate([0,0,fl+w/sqrt(3)]){ rotate([30,0,0]) d_hex(w,t-0.15);
    if(stub>0) translate([t-0.2,0,0]) rotate([30,0,0]) d_hex(w*0.5,stub); }
module d_rail(l) { cube([l,3,rail_width]); for(x=[0,l-5]) translate([x,0,0]) cube([5,rail_height,rail_width]);
    for(z=[0,rail_width-3]) translate([0,0,z]) cube([l,rail_height-3.5,3]); }
module d_rails(x,l,len,row,rows) for(j=[0:1:rows-1]) color(j%2==0?"#eef2f4":"#cfd8dc")
    translate([x+1,r_y0+(row+j)*r_pitch+gap,fl+rail_tip+0.05]) d_rail(len);
module d_stones(lane,from,n,p,c) s_place(lane) translate([-s_l/2+row_slack/2+from,0,0])
    color(c) for(i=[0:1:n-1]) translate([i*p,0,0]) d_disc(stone_across,p,i==n-1?stone_stub:0);
// Example contents: each tray is filled as far as the parts you own go.
module contents(m){
    if(m=="tiles") for(i=[0:lanes-1]){ n=min(t_n,max(0,own[2]-i*t_n));
        translate([0,(i-(lanes-1)/2)*(t_lane+lane_wall),0]){
            for(j=[0:1:n-1]) translate([-t_run/2+row_slack/2+j*tile_pitch,0,0])
                color(j%7==3?"#34495e":"#f4f4f1") d_disc(tile_across,tile_body,stone_stub);
            if(n>0 && n<t_n-1) translate([-t_run/2+(n+1)*tile_pitch-1.2,0,fl])
                rotate([90,0,90]) color("#e78351") divider(t_lane,t_tall*0.72); } }
    if(m=="stones"){
        big=min(own[0],(s_lanes-1)*s_n); full=floor(big/s_n); r=min(s_n-8,big-full*s_n);
        for(i=[0:1:full-1]) d_stones(i,0,s_n,stone_large,"#8a9499");
        d_stones(full,0,r,stone_large,"#8a9499");
        k=ceil((r*stone_large+stone_stub)/s_notch)*s_notch;
        d_stones(full,k+2,min(floor((s_l-k-8)/stone_small),own[1]),stone_small,"#2b2f33");
        if(r>0 && own[1]>0) s_place(full) translate([-s_l/2+k-1.2,0,fl]) rotate([90,0,90]) color("#e78351") divider(s_lane,s_tall*0.72);
    }
    if(m=="rails"){
        for(g=groups,i=[0:len(g[0])-1]) d_rails(x_of(g[0],i),g[0][i],g[0][i]-r_play,g[1],g[2]);
        w=[for(g=groups) if(has_well(g)) g];
        if(len(w)>0) for(j=[0:5]) color(["#c0392b","#27ae60","#2c6fbb","#b8bec2"][min(j,3)])
            translate([hx-8-(j%2)*13.2,r_y0+w[0][1]*r_pitch+9+floor(j/2)*13.2,fl+6.5]) sphere(d=12.7);
    }
    if(m=="action") for(i=[0:min(own_action,len(a_pos))-1]) translate([a_pos[i][0],a_pos[i][1],fl]) color(col(i)){
        linear_extrude(tile_body) hexagon(tile_across); cylinder(r=[14,20,9,17,12,22][i%6],h=[34,22,40,28,38,18][i%6]); }
}
module dock_contents(){
    y=-d_dep/2+d_foot+d_wb;
    for(i=[0:base_plates-1]) color(i%2==0?"#3b4a52":"#55666f") translate([-plate_width/2,y+1+i*plate_thickness,d_base]) cube([plate_width,plate_thickness-0.4,304]);
    for(i=[0:1:clear_levels-1]) color("#a9d3e6",0.75) translate([0,y+d_b1+d_wb+1+i*level_thickness,d_base+139])
        rotate([-90,0,0]) linear_extrude(level_thickness-1) circle(r=150,$fn=6);
}

// ================= output =================
module part(m){
    if(m=="rails") rails_tray(); if(m=="stones") stones_tray(); if(m=="tiles") tiles_tray();
    if(m=="action") action_tray(); if(m=="parts") parts_tray();
}
module view(){
    for(k=[0:n_stacks-1]) let(v=stack_of(k),n=len(v)) translate([k*(in_x+60),0,0]){
        for(i=[0:1:n-1]) translate([0,0,z_of(v,i)+i*explode]){
            color(["#3f6b7a","#5b93a5"][i%2]) part(v[i]);
            if(show_contents) contents(v[i]);
            bolts(h_tray(v[i])-sz);
            if(i>0){ bolts(pz); color("#e78351") latches(explode>0?40:0); }
        }
        translate([0,0,closed_h(v)-h_lid+n*explode]){ color("#3f6b7a") lid(); bolts(pz); color("#e78351") latches(explode>0?40:0); }
    }
    if(show_dock) translate([(n_stacks-1)*(in_x+60)+hx+230,60,0]){
        if(printer=="large") color("#3f6b7a") dock_whole();
        else { color("#3f6b7a") dock(false); color("#5b93a5") dock(true); }
        if(show_contents) dock_contents(); }
}
n_mod=len(all_trays);
if(!in_case){
out_x=in_x+2*wall; out_y=in_y+2*(wall+pu+ear);
assert(n_mod>0,"Nothing to store: add a set, an extra part or a parts tray.");
assert(rows_xl+rows_long+rows_medium<=r_rows,str("Rail rows: at most ",r_rows," in one tray."));
assert(rows_xl==0 || lxl<=in_x,str("Custom long rails must be at most ",in_x-r_play," mm in this size."));
assert(model!="dock_whole" || printer=="large","The one-piece dock needs the large printer. Use the two halves.");
if(max(out_x,out_y)>bed-4) echo(str("WARNING: trays are ",max(out_x,out_y)," mm across, too close to the ",bed," mm bed."));
echo("Tray outside mm: width, depth over latches",out_x,out_y);
echo("Closed height of each stack mm",[for(k=[0:n_stacks-1]) closed_h(stack_of(k))]);
echo("Print: rails, track tiles, height tiles, action, parts trays",n_rails,n_tiles,n_stones,n_action,parts_trays);
echo("Print: lids, latches, docks",n_stacks,n_mod*2*len(lx),n_docks);
echo("Buy: M3 x 25 screws",n_mod*4*len(lx));
echo("One rails tray holds short, medium, long, extra long",cap_rails[0],cap_rails[1],cap_rails[2],rows_xl);
echo("One tray holds: track tiles, large height tiles, action tiles",lanes*t_n,s_lanes*s_n,len(a_pos));
echo("Dock mm: length, depth, height",printer=="large"?dock_one:plate_width,d_dep,d_h);
}
else {
    c_size=[in_x+6+2*rimWidthMm,in_y+6+2*rimWidthMm+2*hingeRadiusMm+2*latchSupportRadius+openingTolerance,boxBottomHeightZMm+boxTopHeightZMm+openingTolerance];
    echo("Case outside mm: width, depth over hinges and latches, closed height",c_size);
    echo("Print: 1 body, 1 lid, 2 latches, handles",case_handle_on?1:0);
    echo("Buy: M3 x 25 screws",case_handle_on?8:6);
    if(max(c_size[0],c_size[1])>bed-4) echo(str("WARNING: the case is ",max(c_size[0],c_size[1])," mm across, too close to the ",bed," mm bed."));
}
if(in_case) case_model();
else if(model=="view") view();
else if(model=="lid") lid();
else if(model=="latch") latch();
else if(model=="divider_tile") divider(t_lane,t_tall*0.72);
else if(model=="divider_stone") divider(s_lane,s_tall*0.72);
else if(model=="dock_left") dock(false);
else if(model=="dock_right") dock(true);
else if(model=="dock_whole") dock_whole();
else if(model=="fit_test") fit_test();
else if(model=="joint_test") joint_test();
else part(model);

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
internalBoxWidthXMm = in_x; 
internalboxLengthYMm = in_y; 
internalboxBottomHeightZMm = c_bh; 
internalBoxTopHeightZMm = c_th; 
boxWallWidthMm = 3.0; 
boxChamferRadiusMm = 4; 
boxSealType = 1; 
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
hingeCenterOffsetMm = c_off(c_station); 
hingeScrewLargeRadiusMm = 1.7; 
hingeScrewSmallRadiusMm = 1.45; 
hingeToleranceMm = 0.2; 
numberOfLatches = numberOfHinges;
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



module LatchMount(latchSupportTotalWidth, latchSupportWidth, latchScrewPositionPct, caseSectionHeight, latchSupportRadius, latchToloerance, mountOffset=undef) {
    
    latchPolyLvl = polyLvl <= 8 ? 8 : polyLvl;
    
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