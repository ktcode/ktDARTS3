//
// ktDARTS3
//
//

gap1 = 0.002;
gap2 = 0.004;
th = 2;

PL=24.5;
BL=47; BW=6.5; BWD=6.5+0.3;
SL=13;
FL=43;

HD=9.2;
WD=9.2;
YD=5.5;
MG=6+0.3;

TXD=(th+1)+PL+BL+SL+FL+(1+th);
TYD=(th+YD+WD)+WD*4+th;
TZD=th+HD*2;




/*
for (a =[0:1:5])
{
translate([2+(12*a), -(th+YD+WD)+(th+YD+WD)+WD*4-5.7/2-1.8, 0]) rotate([0, -30, 4.3]) point();
}

translate([0, WD+WD*2, HD]) darts();
translate([PL+BL+SL+FL, WD+WD*1, HD]) rotate([0, 0, 180]) darts();
translate([0, WD+WD*0, HD]) darts();

translate([FL+(FL*0.74)*0-1.5, -YD, 4.5/2]) rotate([0, -14.5, 180]) flight();
translate([FL+(FL*0.74)*1-1.5, -YD, 4.5/2]) rotate([0, -14.5, 180]) flight();
translate([FL+(FL*0.74)*2-1.5, -YD, 4.5/2]) rotate([0, -14.5, 180]) flight();

translate([PL+BL+SL+FL+1, -YD, 9/2]) rotate([0, 180+13.5, 0]) remover();

*/



futa();

//darts_base();





module darts_base()
{
difference()
{
    union()
    {
        //hako
        translate([-(th+1), -(th+YD+WD), -th]) gawa();
        
        //darts_dai
        translate([FL, WD-(th+(BW/2)), 0]) cube([SL+BL+PL-FL, th+(BW/2)+WD*2+(BW/2)+th, HD]);
        
        //point_dai
        translate([-1, -(th+YD+WD)+(th+YD+WD)+WD*4-5.7, 0]) cube([1+FL+SL+BL+PL-FL, 5.7, HD]);
        
        //remover_dai
        translate([PL+BL+SL+FL+1, -YD, 9/2]) rotate([0, 90+180+13.5, 0]) cylinder(h=20, r=(9+th*2)/2, $fn=100);
        translate([PL+BL+SL+FL-19.9, -YD-5/2, 0]) cube([19.9+1, 5, HD/2-1.2]);
        translate([PL+BL+SL+FL-2, -YD-WD+2.75, 0]) cube([2+1, 15.7-2.75, HD/2]);
        
        //mag
        translate([-1-1+PL+BL+SL+FL+1+th-4, -(th+YD+WD)+(6+0.3)/2+th, -th+TZD-((6+0.2)+th/2)-0.2]) translate([(6+th)/2, 0, (6+th)/2]) rotate([0, -90, 0]) cylinder(h=3, r=(6+0.2+2.2)/2, $fn=100);
        translate([-(th+1)+TXD-th-4+1, -(th+YD+WD), 0]) cube([4, 6+4, HD*2]);

    }
    translate([-(th+1), -(th+YD+WD)-10+gap1, -th]) cube([TXD, 10, TZD+th+gap1,]);
    translate([-(th+1), -(th+YD+WD)-th, TZD-th-gap1]) cube([TXD, 10, TZD+th+gap1,]);
    
    //point
    for (a =[0:1:5])
    {
    translate([2+(12*a), -(th+YD+WD)+(th+YD+WD)+WD*4-5.7/2-1.8, 0]) rotate([0, -30, 4.3]) point();
    }

    //darts
    translate([0, WD+WD*2, HD]) darts_diff();
    translate([PL+BL+SL+FL, WD+WD*1, HD]) rotate([0, 0, 180]) darts_diff();
    translate([0, WD+WD*0, HD]) darts_diff();
    
    //remover
    translate([PL+BL+SL+FL+1, -YD, 9/2]) rotate([0, 180+13.5, 0]) remover_diff();
    
    //stand
    translate([2.6+(FL*0.74)*1-1.2, -YD-5-3.2, 0]) rotate([0, -90, 0]) point();
    translate([2.6+(FL*0.74)*2-1.2, -YD-5-3.2, 0]) rotate([0, -90, 0]) point();
    translate([2.6+(FL*0.74)*3-1.2, -YD-5-3.2, 0]) rotate([0, -90, 0]) point();
    
    //shaft
    translate([PL+BL, WD+WD*2, HD]) shaft_diff();
    translate([PL+BL+SL+FL, 0, 0]) rotate([0, 0, 180]) translate([PL+BL, -(WD+WD*1), HD]) shaft_diff();
    translate([PL+BL, WD+WD*0, HD]) shaft_diff();

    //hinge
    translate([-(th+1)+th+1+5, -(th+YD+WD)+TYD-((2.4+1)+2)/2, -th+((2.4+1)+2)/2]) rotate([0, 90, 0]) cylinder(h=30, r=((2.4+1)+2)/2, $fn=100);
    translate([-(th+1), -(th+YD+WD)+TYD-((2.4+1)+2)/2, -th+((2.4+1)+2)/2]) rotate([0, 90, 0]) cylinder(h=60, r=((2.4+1))/2, $fn=100);
    translate([-(th+1), -(th+YD+WD)+TYD-((2.4+1)+2)/2, -th+((2.4+1)+2)/2]) rotate([0, 90, 0]) cylinder(h=87, r=((2.4+0))/2, $fn=100);
    translate([-(th+1)+60+10, -(th+YD+WD)+TYD-((2.4+1)+2)/2, -th+((2.4+1)+2)/2]) rotate([0, 90, 0]) cylinder(h=87-(60+10)+0.5, r=((2.4+1))/2, $fn=100);
    translate([-(th+1)-gap1, -(th+YD+WD)+TYD-th-gap1, HD]) cube([TXD+gap2, th+gap2, HD+th]);
    translate([-(th+1)+th+1+5, -(th+YD+WD)+TYD-th-0.3/2, -th-gap1]) cube([30, th+0.3/2+gap1, HD+th+gap2]);
    translate([-(th+1)+th+1+5, -(th+YD+WD)+TYD-((2.4+1)+2)/2, -th-gap1]) cube([30, ((2.4+1)+2)/2+gap1, ((2.4+1)+2)/2]);
    //side
    translate([-(th+1)-gap1, -(th+YD+WD)+TYD-th-1.9-gap1, HD]) rotate([45, 0, 0]) cube([th+2+gap2, 13, 13]);
    translate([-(th+1)-gap1, -(th+YD+WD)+TYD-th-1.9-gap1, HD]) rotate([0, 0, 0]) cube([th+gap2, 13, 13]);
    translate([-(th+1)+TXD-th-2-gap1, -(th+YD+WD)+TYD-th-1.9-gap1, HD]) rotate([45, 0, 0]) cube([th+2+gap2, 13, 13]);
    translate([-(th+1)+TXD-th-gap1, -(th+YD+WD)+TYD-th-1.9-gap1, HD]) rotate([0, 0, 0]) cube([th+gap2, 13, 13]);
    //jiku
    //translate([-(th+1)+th+1+FL+0.3/2, -(th+YD+WD)+TYD-4.5/2, -th+4.5/2]) rotate([0, 90, 0]) cylinder(h=30-0.3, r=2.5/2, $fn=100);
    //translate([-(th+1)+th+1+FL+30, -(th+YD+WD)+TYD-4.5/2, -th+4.5/2]) rotate([0, 90, 0]) cylinder(h=15, r=1.5/2, $fn=100);
    //translate([-(th+1), -(th+YD+WD)+TYD-4.5/2, -th+4.5/2]) rotate([0, 90, 0]) cylinder(h=th+1+FL, r=1.5/2, $fn=100);
    
    //kado
    translate([-(th+1)-2.5, -(th+YD+WD)-2.5, -th+(TZD+th)/2-gap1]) rotate([0, 0, 45]) cube([10, 10, TZD+th+gap2], center=true);
    translate([-(th+1)+TXD+2.5, -(th+YD+WD)-2.5, -th+(TZD+th)/2-gap1]) rotate([0, 0, 45]) cube([10, 10, TZD+th+gap2], center=true);
    translate([-(th+1)+TXD+2.5, -(th+YD+WD)+TYD+2.5, -th+(TZD+th)/2-gap1]) rotate([0, 0, 45]) cube([10, 10, TZD+th+gap2], center=true);
    translate([-(th+1)-2.5, -(th+YD+WD)+TYD+2.5, -th+(TZD+th)/2-gap1]) rotate([0, 0, 45]) cube([10, 10, TZD+th+gap2], center=true);
    //translate([-(th+1)+TXD/2-gap1, -(th+YD+WD)-2.5, -th-2.5-CD]) rotate([45, 0, 0]) cube([TXD+gap2, 10, 10], center=true);
    //translate([-(th+1)+TXD/2-gap1, -(th+YD+WD)+TYD+2.5, -th-2.5-CD]) rotate([45, 0, 0]) cube([TXD+gap2, 10, 10], center=true);
    translate([-(th+1)-2.5, -(th+YD+WD)+TYD/2-gap1, -th-2.5]) rotate([0, 45, 0]) cube([10, TYD+gap2, 10], center=true);
    translate([-(th+1)+TXD+2.5, -(th+YD+WD)+TYD/2-gap1, -th-2.5]) rotate([0, 45, 0]) cube([10, TYD+gap2, 10], center=true);

    //mag
    //translate([-1-1+PL+BL+SL+FL+1+th-4-1, -(th+YD+WD)+(6+0.3)/2+(6+0.5)+th, -th+TZD-((6+0.2)+th/2)]) translate([(6+th)/2, 0, (6+th)/2]) rotate([0, -90, 0]) cylinder(h=3, r=(6+0.3)/2, $fn=100);
    //#translate([-1-1+PL+BL+SL+FL+1+th-4, -(th+YD+WD)+(6+0.3)/2+th, -th+TZD-((6+0.2)+th/2)-0.2]) translate([(6+th)/2, 0, (6+th)/2]) rotate([0, -90, 0]) cylinder(h=3, r=(6+0.2)/2, $fn=100);
    //translate([-(th+1)+TXD-th-4, -(th+YD+WD)-13+7+th+11.5, HD*2-8]) cube([4, 13, 8]);

    #translate([1, -(th+YD+WD)+MG/2+1, -th+TZD-3-0.3-3]) cylinder(h=3+gap1, r=MG/2, $fn=100);
    translate([-(th+1), -(th+YD+WD), -th+TZD-3-0.3]) cube([MG+1*2+0.5, MG+1*2+0.5, 10]);

    
    /*
    #translate([-10, -200+22, -100]) cube([200, 200, 200,]);
    #translate([-200+60, -100, -100]) cube([200, 200, 200,]);
    #translate([200-110, -100, -100]) cube([200, 200, 200,]);
    #translate([-10, 0+32, -100]) cube([200, 200, 200,]);
    */
}
difference()
{
    union()
    {
        translate([2.6+(FL*0.74)*1, -YD+5, 0]) rotate([0, 0, 180-36]) translate([0, -5.7, 0]) cube([10, 5.7, HD]);
        translate([2.6+(FL*0.74)*1, -YD+5, 0]) rotate([0, 0, 180-16]) translate([0, -5.7, 0]) cube([17-1.8, 5.7, HD]);
        translate([2.6+(FL*0.74)*2, -YD+5, 0]) rotate([0, 0, 180-36]) translate([0, -5.7, 0]) cube([10, 5.7, HD]);
        translate([2.6+(FL*0.74)*2, -YD+5, 0]) rotate([0, 0, 180-16]) translate([0, -5.7, 0]) cube([17-1.8, 5.7, HD]);
        //translate([2.6+(FL*0.74)*3, -YD+5, 0]) rotate([0, 0, 180-36]) translate([0, -5.7, 0]) cube([10, 5.7, HD]);
        //translate([2.6+(FL*0.74)*3, -YD+5, 0]) rotate([0, 0, 180-16]) translate([0, -5.7, 0]) cube([17, 5.7, HD]);
        translate([2.6+(FL*0.74)*3, -YD+5, 0]) rotate([0, 0, 180-16]) translate([0, -th, 0]) cube([17-1.8, th, HD]);
        translate([2.6+(FL*0.74)*1, -YD-5, 0]) rotate([0, 0, 180+36]) cube([10, 5.7+3, HD*2+th]);
        translate([2.6+(FL*0.74)*1, -YD-5, 0]) rotate([0, 0, 180+16]) cube([17-1.8, 5.7, HD*2+th]);
        translate([2.6+(FL*0.74)*2, -YD-5, 0]) rotate([0, 0, 180+36]) cube([10, 5.7+3, HD*2+th]);
        translate([2.6+(FL*0.74)*2, -YD-5, 0]) rotate([0, 0, 180+16]) cube([17-1.8, 5.7, HD*2+th]);
        translate([2.6+(FL*0.74)*3, -YD-5, 0]) rotate([0, 0, 180+36]) cube([10, 5.7+3, HD*2+th]);
        translate([2.6+(FL*0.74)*3, -YD-5, 0]) rotate([0, 0, 180+16]) cube([17-1.8, 5.7, HD*2+th]);

        translate([2.6+(FL*0.74)*0+3.35, -YD+5+4.6, 0]) rotate([0, 0, 180+49]) translate([0, -6.2, 0]) cube([17-1.8, 6.2, HD-1.4]);
        translate([2.6+(FL*0.74)*0+3.35, -YD-5-4.6, 0]) rotate([0, 0, 180-49]) cube([17-1.8, 6.2, -th+TZD-3-0.3]); //HD-1.4]);

    }
    translate([-(th+1), WD-(th+(BW/2))+th-0.5, -th]) cube([TXD, 10, TZD+gap1,]);
    translate([-(th+1), -(th+YD+WD)-10+gap1, -th]) cube([TXD, 10, TZD+th+gap1,]);
    translate([-(th+1)-10+gap1, -(th+YD+WD)-10, -th]) cube([10, TYD, TZD+th+gap1,]);
    
    //stand
    translate([2.6+(FL*0.74)*1-1.2, -YD-5-3.2, 0]) rotate([0, -90, 0]) point();
    translate([2.6+(FL*0.74)*2-1.2, -YD-5-3.2, 0]) rotate([0, -90, 0]) point();
    translate([2.6+(FL*0.74)*3-1.2, -YD-5-3.2, 0]) rotate([0, -90, 0]) point();
    
    //kado
    translate([-(th+1)+TXD/2-gap1, -(th+YD+WD)-2.5, -th+TZD+th+2.5]) rotate([45, 0, 0]) cube([TXD+gap2, 10, 10], center=true);

    //mag
    #translate([1, -(th+YD+WD)+MG/2+1, -th+TZD-3-0.3-3]) cylinder(h=3+gap1, r=MG/2, $fn=100);
    translate([-(th+1), -(th+YD+WD), -th+TZD-3-0.3]) cube([MG+1*2+0.5, MG+1*2+0.5, 10]);

}
}




module futa(R=0)
{
rotate([R, 0, 0])
//color("white", 0.5) 
difference()
{
    union()
    {
        translate([-(th+1), -(th+YD+WD), -th+TZD]) cube([TXD, TYD, th]);
        
        //darts_dai
        translate([FL, WD-th, HD+BWD/2]) cube([SL+BL+PL-FL, th+WD*2+th, HD-BWD/2]);

        //hinge
        //translate([-(th+1)+th+1+FL+2/2, -(th+YD+WD)+TYD-((2.4+1)+2)/2, -th+((2.4+1)+2)/2]) rotate([0, 90, 0]) cylinder(h=30-2, r=(((2.4+1)+2)-0.3)/2, $fn=100);
        //translate([-(th+1)+th+1+FL+2/2, -(th+YD+WD)+TYD-th, 0-0.3]) cube([30-2, th, HD+0.3+0.5]);
        //side
        translate([-(th+1), -(th+YD+WD)+TYD-th, HD+0.5]) cube([TXD, th, HD+th-0.5]);
        translate([-(th+1), -(th+YD+WD)+TYD-th-1.9+0.2, HD+0.5]) rotate([45, 0, 0]) cube([th, 13, 13]);
        translate([-(th+1), -(th+YD+WD)+TYD-th-1.9+0.2, HD+0.5]) cube([th, th+1.9, HD+th]);
        translate([-(th+1)+TXD-th, -(th+YD+WD)+TYD-th-1.9+0.2, HD+0.5]) rotate([45, 0 ,0]) cube([th, 13, 13]);
        translate([-(th+1)+TXD-th, -(th+YD+WD)+TYD-th-1.9+0.2, HD+0.5]) cube([th, th+1.9, HD+th]);
        
        //mag
        //translate([-1-1+PL+BL+SL+FL+1+th-4, -(th+YD+WD)+(6+0.3)/2+(6+0.5)+th, -th+TZD-((6+0.2)+th/2)]) translate([(6+th)/2, 0, (6+th)/2]) rotate([0, -90, 0]) cylinder(h=3+1, r=(6+0.3+2.2)/2, $fn=100);
        //translate([-1-1+PL+BL+SL+FL+1+th-4-4, -(th+YD+WD)+(6+0.3)/2+(6+0.5)-4+th, -th+TZD-4-4]) translate([(6+th)/2, 0, (6+th)/2+0.3*2])  cube([4, 8, 4]);
        
        translate([-(th+1), -(th+YD+WD), -th+TZD-3]) cube([MG+1*2+0.5, MG+1*2+0.5, 3]);
        translate([-(th+1), -(th+YD+WD)+TYD-(MG+1*2+0.5), HD+0.5]) cube([MG+1*2+0.5, MG+1*2+0.5, HD]);
        translate([-(th+1)+TXD-(MG+1*2+0.5), -(th+YD+WD), -th+TZD-3]) cube([MG+1*2+0.5, MG+1*2+0.5, 3]);
        translate([-(th+1)+TXD-(MG+1*2+0.5), -(th+YD+WD)+TYD-(MG+1*2+0.5), HD+0.5]) cube([MG+1*2+0.5, MG+1*2+0.5, HD]);

    }

    //jiku
    //translate([-(th+1)+th+1+FL+0.3/2, -(th+YD+WD)+TYD-4.5/2, -th+4.5/2]) rotate([0, 90, 0]) cylinder(h=30-0.3, r=2.5/2, $fn=100);
    //translate([-(th+1)+th+1+FL+30, -(th+YD+WD)+TYD-4.5/2, -th+4.5/2]) rotate([0, 90, 0]) cylinder(h=15, r=1.5/2, $fn=100);
    //translate([-(th+1), -(th+YD+WD)+TYD-4.5/2, -th+4.5/2]) rotate([0, 90, 0]) cylinder(h=th+1+FL, r=1.5/2, $fn=100);

    //darts
    translate([0, WD+WD*2, HD]) darts_diff();
    translate([PL+BL+SL+FL, WD+WD*1, HD]) rotate([0, 0, 180]) darts_diff();
    translate([0, WD+WD*0, HD]) darts_diff();
    
    //hinge
    //#translate([-(th+1)+th+1+FL+0.3/2, -(th+YD+WD)+TYD-((2.4+1)+2)/2, -th+((2.4+1)+2)/2]) rotate([0, 90, 0]) cylinder(h=30-0.3, r=(2.4+1)/2, $fn=100);

    //stand
    translate([2.6+(FL*0.74)*1, -YD-5, 0]) rotate([0, 0, 180+36]) cube([10, 5.7+3, HD*2+th+gap1]);
    translate([2.6+(FL*0.74)*1, -YD-5, 0]) rotate([0, 0, 180+16]) cube([17-1.8, 5.7, HD*2+th+gap1]);
    translate([2.6+(FL*0.74)*2, -YD-5, 0]) rotate([0, 0, 180+36]) cube([10, 5.7+3, HD*2+th+gap1]);
    translate([2.6+(FL*0.74)*2, -YD-5, 0]) rotate([0, 0, 180+16]) cube([17-1.8, 5.7, HD*2+th+gap1]);
    translate([2.6+(FL*0.74)*3, -YD-5, 0]) rotate([0, 0, 180+36]) cube([10, 5.7+3, HD*2+th+gap1]);
    translate([2.6+(FL*0.74)*3, -YD-5, 0]) rotate([0, 0, 180+16]) cube([17-1.8, 5.7, HD*2+th+gap1]);
    
    //for side
    translate([-(th+1)-gap1, -(th+YD+WD), -th+TZD+th-gap1]) cube([TXD+gap2, TYD, 15]);
    translate([-(th+1)-gap1, -(th+YD+WD)+TYD-th+th-gap1, -th]) cube([TXD+gap2, th+10, HD*2+th+10]);

    //kado
    translate([-(th+1)-2.5, -(th+YD+WD)-2.5, -th+(TZD+th)/2-gap1]) rotate([0, 0, 45]) cube([10, 10, TZD+th+gap2], center=true);
    translate([-(th+1)+TXD+2.5, -(th+YD+WD)-2.5, -th+(TZD+th)/2-gap1]) rotate([0, 0, 45]) cube([10, 10, TZD+th+gap2], center=true);
    translate([-(th+1)+TXD+2.5, -(th+YD+WD)+TYD+2.5, -th+(TZD+th)/2-gap1]) rotate([0, 0, 45]) cube([10, 10, TZD+th+gap2], center=true);
    translate([-(th+1)-2.5, -(th+YD+WD)+TYD+2.5, -th+(TZD+th)/2-gap1]) rotate([0, 0, 45]) cube([10, 10, TZD+th+gap2], center=true);
    translate([-(th+1)+TXD/2-gap1, -(th+YD+WD)-2.5, -th-2.5]) rotate([45, 0, 0]) cube([TXD+gap2, 10, 10], center=true);
    //translate([-(th+1)+TXD/2-gap1, -(th+YD+WD)+TYD+2.5, -th-2.5]) rotate([45, 0, 0]) cube([TXD+gap2, 10, 10], center=true);
    translate([-(th+1)-2.5, -(th+YD+WD)+TYD/2-gap1, -th-2.5]) rotate([0, 45, 0]) cube([10, TYD+gap2, 10], center=true);
    translate([-(th+1)+TXD+2.5, -(th+YD+WD)+TYD/2-gap1, -th-2.5]) rotate([0, 45, 0]) cube([10, TYD+gap2, 10], center=true);

    translate([-(th+1)-2.5, -(th+YD+WD)-2.5, -th+(TZD+th)/2-gap1]) rotate([0, 0, 45]) cube([10, 10, TZD+th+gap2], center=true);
    translate([-(th+1)+TXD+2.5, -(th+YD+WD)-2.5, -th+(TZD+th)/2-gap1]) rotate([0, 0, 45]) cube([10, 10, TZD+th+gap2], center=true);
    translate([-(th+1)+TXD+2.5, -(th+YD+WD)+TYD+2.5, -th+(TZD+th)/2-gap1]) rotate([0, 0, 45]) cube([10, 10, TZD+th+gap2], center=true);
    translate([-(th+1)-2.5, -(th+YD+WD)+TYD+2.5, -th+(TZD+th)/2-gap1]) rotate([0, 0, 45]) cube([10, 10, TZD+th+gap2], center=true);
    translate([-(th+1)+TXD/2-gap1, -(th+YD+WD)+TYD+2.5, -th+TZD+th+2.5]) rotate([45, 0, 0]) cube([TXD+gap2, 10, 10], center=true);
    translate([-(th+1)-2.5, -(th+YD+WD)+TYD/2-gap1, -th+TZD+th+2.5]) rotate([0, 45, 0]) cube([10, TYD+gap2, 10], center=true);
    translate([-(th+1)+TXD+2.5, -(th+YD+WD)+TYD/2-gap1, -th+TZD+th+2.5]) rotate([0, 45, 0]) cube([10, TYD+gap2, 10], center=true);

    translate([-(th+1)+TXD/2-gap1, -(th+YD+WD)-2.5, -th+TZD+th+2.5]) rotate([45, 0, 0]) cube([TXD+gap2, 10, 10], center=true);

    //point
    //for (a =[0:1:5])
    //{
    //translate([20+2+(12*a), WD-th-gap1, HD+BWD/2-gap1]) cube([10, th+WD*2+th+gap2, HD-BWD/2+gap1]);
    //}
    
    //mag
    //#translate([-1-1+PL+BL+SL+FL+1+th-4-1, -(th+YD+WD)+(6+0.3)/2+(6+0.5)+th, -th+TZD-((6+0.2)+th/2)]) translate([(6+th)/2, 0, (6+th)/2]) rotate([0, -90, 0]) cylinder(h=3, r=(6+0.3)/2, $fn=100);
    //#translate([-1-1+PL+BL+SL+FL+1+th-4, -(th+YD+WD)+(6+0.3)/2+th, -th+TZD-((6+0.2)+th/2)]) translate([(6+th)/2, 0, (6+th)/2]) rotate([0, -90, 0]) cylinder(h=3, r=(6+0.2)/2, $fn=100);
    //translate([-(th+1)+TXD-th-4, -(th+YD+WD)-13+7+th, HD*2-13]) cube([4, 13, 13]);

    #translate([1, -(th+YD+WD)+MG/2+1, -th+TZD-3]) cylinder(h=3+gap1, r=MG/2, $fn=100);
    translate([-(th+1)+(MG+1*2+0.5), -(th+YD+WD)+(MG+1*2+0.5), -th+TZD-3+3/2]) rotate([0, 0, 45]) cube([MG+1*2+0.5, MG+1*2+0.5, 3], center=true);

    #translate([1, -(th+YD+WD)+TYD-(MG+1*2+0.5)/2, HD+0.5]) cylinder(h=3+gap1, r=MG/2, $fn=100);
    translate([-(th+1)+(MG+1*2+0.5), -(th+YD+WD)+TYD-(MG+1*2+0.5), -th+TZD-HD/2]) rotate([0, 0, 45]) cube([MG+1*2+0.5, MG+1*2+0.5, HD], center=true);

    #translate([-(th+1)+TXD-1-MG/2, -(th+YD+WD)+MG/2+1, -th+TZD-3]) cylinder(h=3+gap1, r=MG/2, $fn=100);
    #translate([-(th+1)+TXD-(MG+1*2+0.5), -(th+YD+WD)+(MG+1*2+0.5), -th+TZD-3+3/2]) rotate([0, 0, 45]) cube([MG+1*2+0.5, MG+1*2+0.5, 3], center=true);
    
    #translate([-(th+1)+TXD-1-MG/2, -(th+YD+WD)+TYD-1-MG/2, HD+0.5]) cylinder(h=3+gap1, r=MG/2, $fn=100);
    translate([-(th+1)+TXD-(MG+1*2+0.5), -(th+YD+WD)+TYD-(MG+1*2+0.5), -th+TZD-HD/2]) rotate([0, 0, 45]) cube([MG+1*2+0.5, MG+1*2+0.5, HD], center=true);

    
    //#translate([7, -200+42, -100]) cube([200, 200, 200,]);
}
}




module waku()
{
difference()
{
    union()
    {
        translate([0, 0, 0]) cube([TXD, TYD, TZD]);
    }
}
}
module gawa()
{
difference()
{
    union()
    {
        waku();
    }
    translate([th, th, th+gap1]) scale([1-((th*2)/TXD), 1-((th*2)/TYD), 1-((th*1)/TZD)]) waku();
}
}






module darts()
{
translate([0, 0, 0]) point();
translate([PL, 0, 0]) barrel();
translate([PL+BL, 0, 0]) shaft();
translate([PL+BL+SL, 0, 0]) flight();
}
module darts_diff()
{
translate([PL, 0, 0]) barrel_diff();
}

module point()
{
color("#333") translate([0, 0, 0]) rotate([0, 90, 0]) cylinder(h=16, r1=2/2, r2=3.0/2, $fn=100);
color("#333") translate([16-gap1, 0, 0]) rotate([0, 90, 0]) cylinder(h=PL-16, r1=3.0/2, r2=5.7/2, $fn=100);
color("#333") translate([PL-gap2, 0, 0]) rotate([0, 90, 0]) cylinder(h=5.5, r=4.5/2, $fn=100);
}

module barrel()
{
color("silver") translate([0, 0, 0]) rotate([0, 90, 0]) cylinder(h=2.5, r1=5.7/2, r2=BW/2, $fn=100);
color("silver") translate([2.5, 0, 0]) rotate([0, 90, 0]) cylinder(h=BL-2.5-1.25, r1=BW/2, r2=BW/2, $fn=100);
color("silver") translate([2.5+(BL-2.5-1.25), 0, 0]) rotate([0, 90, 0]) cylinder(h=1.25, r1=BW/2, r2=5.7/2, $fn=100);
}
module barrel_diff()
{
translate([0, 0, 0]) rotate([0, 90, 0]) cylinder(h=BL+SL, r1=BWD/2, r2=BWD/2, $fn=100);
translate([0, -BWD/2, 0]) cube([BL+SL, BWD, BWD/2+gap1]);
}

module shaft()
{
color("#333") translate([0, 0, 0]) rotate([0, 90, 0]) cylinder(h=SL, r1=5.7/2, r2=4.5/2, $fn=100);
}
module shaft_diff()
{
translate([0, -3.5/2, -6/2-BWD+0.6]) cube([28, 3.5, 6+3]);
translate([-7, -6/2, -6/2-BWD]) cube([10, 6, 6+3]);
translate([28-17, -6/2, -6/2-BWD+0.6]) cube([17, 6, 6+3]);
}

module flight()
{
rotate([45, 0, 0])
for (a =[0:90:270])
{
    rotate([a, 0, 0])
    difference()
    {
        union()
        {
            color("white") translate([0, 0, -0.5/2]) cube([FL, 25/2, 0.5]);
        }
        translate([0, 4.5/2, -0.5]) rotate([0, 0, 21]) cube([FL, 25/2, 1]);
        translate([FL, 0, -0.5]) rotate([0, 0, 90-52]) cube([25/2, FL, 1]);

    }
}
color("white") translate([0, 0, 0]) rotate([0, 90, 0]) cylinder(h=FL, r1=4.5/2, r2=1/2, $fn=100);
}

module remover()
{
color("DarkSlateGray") translate([0, 0, 0]) rotate([0, 90, 0]) cylinder(h=33.5, r=9/2, $fn=100);
color("DarkSlateGray") translate([33.5, -2/2, -9/2]) cube([11-9/2, 2, 9]);
color("DarkSlateGray") translate([33.5+11-9/2, 2/2, 0]) rotate([90, 0, 0]) cylinder(h=2, r=9/2, $fn=100);
}
module remover_diff()
{
translate([0, 0, 0]) rotate([0, 90, 0]) cylinder(h=33.5+100, r=(9+0.7)/2, $fn=100);
}


