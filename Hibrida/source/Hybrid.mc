using Toybox.Application as App;
using Toybox.WatchUi as Ui;
using Toybox.Graphics as G;
using Toybox.System as Sys;
using Toybox.ActivityMonitor as AM;
using Toybox.Time as Time;
using Toybox.Time.Gregorian as Greg;
class HybridApp extends App.AppBase {
function initialize(){AppBase.initialize();}
function getInitialView(){return [new HybridView()];}
}
class HybridView extends Ui.DataField {
var data;
function initialize(){DataField.initialize();}
function compute(info){data=info;return 0;}
function txt(dc,x,y,s,f,color){dc.setColor(color,G.COLOR_TRANSPARENT);dc.drawText(x,y,f,s,G.TEXT_JUSTIFY_CENTER|G.TEXT_JUSTIFY_VCENTER);}
function field(dc,x,y,l,v){txt(dc,x,y-12,l,G.FONT_XTINY,0xAAAAAA);txt(dc,x,y+12,v,G.FONT_SMALL,G.COLOR_WHITE);}
function val(v){return v==null?"--":v.toString();}
function pace(v){if(v==null||v<=0){return "--:--";}var s=(1000.0/v).toNumber();return (s/60).format("%d")+":"+(s%60).format("%02d");}
function duration(v){if(v==null){return "--:--";}var s=(v/1000).toNumber();return (s/60).format("%02d")+":"+(s%60).format("%02d");}
function onUpdate(dc){dc.setColor(G.COLOR_WHITE,G.COLOR_BLACK);dc.clear();var c=dc.getWidth()/2;var a=0xB5F500;
if(data==null){return;}var hr=val(data.currentHeartRate);var speed=pace(data.currentSpeed);var avg=pace(data.averageSpeed);var dist=data.elapsedDistance==null?"--":(data.elapsedDistance/1000.0).format("%.2f");var time=duration(data.timerTime);
txt(dc,c,48,time,G.FONT_MEDIUM,G.COLOR_WHITE);
txt(dc,c,90,"Ritmo actual",G.FONT_SMALL,a);
txt(dc,c,140,speed,G.FONT_NUMBER_HOT,a);
field(dc,c-65,210,"FC",hr);field(dc,c+65,210,"Distancia km",dist);
field(dc,c-65,265,"Ritmo medio",avg);field(dc,c+65,265,"Cadencia",val(data.currentCadence));
}
}
