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
class HybridView extends Ui.WatchFace {
function initialize(){WatchFace.initialize();}
var lime=0xB5F500;
function txt(dc,x,y,s,f,color){dc.setColor(color,G.COLOR_TRANSPARENT);dc.drawText(x,y,f,s,G.TEXT_JUSTIFY_CENTER|G.TEXT_JUSTIFY_VCENTER);}
function val(v){return v==null?"--":v.toString();}
function line(dc,x,y,x2,y2){dc.setColor(0x454545,G.COLOR_TRANSPARENT);dc.drawLine(x,y,x2,y2);}
function arc(dc,p){dc.setPenWidth(5);dc.setColor(0x303030,G.COLOR_TRANSPARENT);dc.drawArc(180,180,164,G.ARC_CLOCKWISE,140,40);dc.setColor(lime,G.COLOR_TRANSPARENT);dc.drawArc(180,180,164,G.ARC_CLOCKWISE,140,140-100*p);dc.setPenWidth(1);}
function cell(dc,x,y,label,value){txt(dc,x,y,value,G.FONT_MEDIUM,G.COLOR_WHITE);txt(dc,x,y+23,label,G.FONT_XTINY,0xBBBBBB);}
function heart(dc,x,y){dc.setColor(0xFF655A,G.COLOR_TRANSPARENT);dc.fillCircle(x-4,y-3,5);dc.fillCircle(x+4,y-3,5);dc.fillPolygon([[x-9,y-2],[x+9,y-2],[x,y+9]]);}

function onUpdate(dc){dc.setColor(G.COLOR_WHITE,G.COLOR_BLACK);dc.clear();
var t=Sys.getClockTime();var d=Greg.info(Time.now(),Time.FORMAT_SHORT);var info=AM.getInfo();var bat=Sys.getSystemStats().battery;
arc(dc,bat/100.0);dc.setColor(lime,G.COLOR_TRANSPARENT);dc.drawRectangle(135,36,23,12);dc.fillRectangle(159,39,3,6);dc.fillRectangle(137,38,(19*bat/100).toNumber(),8);
txt(dc,190,43,bat.format("%d")+"%",G.FONT_XTINY,G.COLOR_WHITE);
txt(dc,180,68,d.day.toString()+"/"+d.month.toString(),G.FONT_SMALL,G.COLOR_WHITE);
var h=t.hour.format("%02d")+":";var m=t.min.format("%02d");var f=G.FONT_NUMBER_HOT;var w1=dc.getTextWidthInPixels(h,f);var w2=dc.getTextWidthInPixels(m,f);var x=(360-w1-w2)/2;dc.setColor(G.COLOR_WHITE,G.COLOR_TRANSPARENT);dc.drawText(x,119,f,h,G.TEXT_JUSTIFY_LEFT|G.TEXT_JUSTIFY_VCENTER);dc.setColor(lime,G.COLOR_TRANSPARENT);dc.drawText(x+w1,119,f,m,G.TEXT_JUSTIFY_LEFT|G.TEXT_JUSTIFY_VCENTER);
line(dc,48,158,312,158);line(dc,48,220,312,220);line(dc,58,279,302,279);line(dc,134,160,134,278);line(dc,226,160,226,278);
var hr=Act.getActivityInfo().currentHeartRate;heart(dc,54,180);cell(dc,94,181,"FC",val(hr));cell(dc,180,181,"VFC","--");cell(dc,266,181,"Prep.","--");
var vo=null;var prof=UP.getProfile();if(prof!=null && prof has :vo2maxRunning){vo=prof.vo2maxRunning;}
cell(dc,91,242,"Body Batt.","--");cell(dc,180,242,"VO2 max",val(vo));cell(dc,269,242,"Recup.","--");
cell(dc,115,300,"Pasos",val(info.steps));cell(dc,245,300,"Km sem.","--");
if(info.stepGoal!=null&&info.stepGoal>0&&info.steps!=null){var p=info.steps*1.0/info.stepGoal;if(p>1){p=1;}dc.setColor(0x303030,G.COLOR_TRANSPARENT);dc.fillRectangle(110,333,140,5);dc.setColor(lime,G.COLOR_TRANSPARENT);dc.fillRectangle(110,333,(140*p).toNumber(),5);}
}}
