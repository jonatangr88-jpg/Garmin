using Toybox.Application as App;
using Toybox.WatchUi as Ui;
using Toybox.Graphics as G;
using Toybox.System as Sys;
using Toybox.ActivityMonitor as AM;
using Toybox.Time as Time;
using Toybox.Time.Gregorian as Greg;
using Toybox.Activity as Act;
using Toybox.UserProfile as UP;
class HybridApp extends App.AppBase {
function initialize(){AppBase.initialize();}
function getInitialView(){return [new HybridView()];}
}
class HybridView extends Ui.DataField {
var data;
function initialize(){DataField.initialize();}
function compute(info){data=info;return 0;}
var lime=0xB5F500;
function txt(dc,x,y,s,f,color){dc.setColor(color,G.COLOR_TRANSPARENT);dc.drawText(x,y,f,s,G.TEXT_JUSTIFY_CENTER|G.TEXT_JUSTIFY_VCENTER);}
function val(v){return v==null?"--":v.toString();}
function line(dc,x,y,x2,y2){dc.setColor(0x454545,G.COLOR_TRANSPARENT);dc.drawLine(x,y,x2,y2);}
function arc(dc,p){dc.setPenWidth(5);dc.setColor(0x303030,G.COLOR_TRANSPARENT);dc.drawArc(180,180,164,G.ARC_CLOCKWISE,140,40);dc.setColor(lime,G.COLOR_TRANSPARENT);dc.drawArc(180,180,164,G.ARC_CLOCKWISE,140,140-100*p);dc.setPenWidth(1);}
function cell(dc,x,y,label,value){txt(dc,x,y,value,G.FONT_MEDIUM,G.COLOR_WHITE);txt(dc,x,y+23,label,G.FONT_XTINY,0xBBBBBB);}
function heart(dc,x,y){dc.setColor(0xFF655A,G.COLOR_TRANSPARENT);dc.fillCircle(x-4,y-3,5);dc.fillCircle(x+4,y-3,5);dc.fillPolygon([[x-9,y-2],[x+9,y-2],[x,y+9]]);}

function pace(v){if(v==null||v<=0){return "--:--";}var s=(1000.0/v).toNumber();return (s/60).format("%d")+":"+(s%60).format("%02d");}
function duration(v){if(v==null){return "--:--";}var s=(v/1000).toNumber();return (s/60).format("%02d")+":"+(s%60).format("%02d");}
function onUpdate(dc){dc.setColor(G.COLOR_WHITE,G.COLOR_BLACK);dc.clear();if(data==null){return;}arc(dc,1.0);
txt(dc,180,48,duration(data.timerTime),G.FONT_MEDIUM,G.COLOR_WHITE);line(dc,88,68,272,68);txt(dc,180,84,"Ritmo",G.FONT_XTINY,0xBBBBBB);txt(dc,180,119,pace(data.currentSpeed),G.FONT_NUMBER_HOT,G.COLOR_WHITE);txt(dc,282,136,"/km",G.FONT_XTINY,G.COLOR_WHITE);
line(dc,38,154,322,154);line(dc,180,155,180,307);line(dc,43,222,317,222);line(dc,65,268,295,268);
txt(dc,105,171,"Distancia",G.FONT_XTINY,0xBBBBBB);txt(dc,255,171,"FC",G.FONT_XTINY,0xBBBBBB);
var dist=data.elapsedDistance==null?"--":(data.elapsedDistance/1000.0).format("%.2f");txt(dc,105,196,dist+" km",G.FONT_MEDIUM,G.COLOR_WHITE);heart(dc,213,196);txt(dc,266,196,val(data.currentHeartRate),G.FONT_MEDIUM,G.COLOR_WHITE);
txt(dc,105,237,"Zona",G.FONT_XTINY,0xBBBBBB);var zone="--";if(data has :currentHeartRateZone){zone=val(data.currentHeartRateZone);}txt(dc,105,253,zone,G.FONT_SMALL,lime);txt(dc,255,237,"Cadencia",G.FONT_XTINY,0xBBBBBB);txt(dc,255,253,val(data.currentCadence),G.FONT_SMALL,G.COLOR_WHITE);
var vert=null;var power=null;if(data has :verticalOscillation){vert=data.verticalOscillation;}if(data has :currentPower){power=data.currentPower;}cell(dc,110,287,"F. vert.",val(vert));cell(dc,250,287,"Potencia",val(power));
}}
