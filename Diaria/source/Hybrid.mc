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
class HybridView extends Ui.WatchFace {
var data;
function initialize(){WatchFace.initialize();}

function txt(dc,x,y,s,f,color){dc.setColor(color,G.COLOR_TRANSPARENT);dc.drawText(x,y,f,s,G.TEXT_JUSTIFY_CENTER|G.TEXT_JUSTIFY_VCENTER);}
function field(dc,x,y,l,v){txt(dc,x,y-12,l,G.FONT_XTINY,0xAAAAAA);txt(dc,x,y+12,v,G.FONT_SMALL,G.COLOR_WHITE);}
function val(v){return v==null?"--":v.toString();}
function pace(v){if(v==null||v<=0){return "--:--";}var s=(1000.0/v).toNumber();return (s/60).format("%d")+":"+(s%60).format("%02d");}
function duration(v){if(v==null){return "--:--";}var s=(v/1000).toNumber();return (s/60).format("%02d")+":"+(s%60).format("%02d");}
function onUpdate(dc){dc.setColor(G.COLOR_WHITE,G.COLOR_BLACK);dc.clear();var c=dc.getWidth()/2;var a=0xB5F500;
var t=Sys.getClockTime();var d=Greg.info(Time.now(),Time.FORMAT_SHORT);var info=AM.getInfo();
txt(dc,c,36,Sys.getSystemStats().battery.format("%d")+"%",G.FONT_SMALL,a);
txt(dc,c,65,d.day.toString()+"/"+d.month.toString(),G.FONT_SMALL,G.COLOR_WHITE);
txt(dc,c,116,t.hour.format("%02d")+":"+t.min.format("%02d"),G.FONT_NUMBER_HOT,G.COLOR_WHITE);
var labels=["FC","VFC","Prep.","Body Batt.","VO2 max","Recup.","Pasos","Km sem."];
var values=["--","--","--","--","--","--",val(info.steps),"--"];
for(var i=0;i<8;i++){var x=i<6?c+(i%3-1)*90:c+(i==6?-65:65);var y=i<6?185+(i/3)*53:294;field(dc,x,y,labels[i],values[i]);}
if(info.stepGoal!=null&&info.stepGoal>0&&info.steps!=null){dc.setColor(0x444444,G.COLOR_TRANSPARENT);dc.fillRectangle(c-65,327,130,4);dc.setColor(a,G.COLOR_TRANSPARENT);var f=info.steps*1.0/info.stepGoal;if(f>1){f=1;}dc.fillRectangle(c-65,327,(130*f).toNumber(),4);}
}
}
