60000 rem test library. call 60000 first.
60010 open 1,9,2,"result,s,w":zp=0:zf=0:return
60100 rem check a number. zt$ name, za actual, ze expected.
60110 if za=ze then zp=zp+1:print#1,"pass ";zt$:return
60120 zf=zf+1:print#1,"fail ";zt$;": got";za;", expected";ze:return
60200 rem check a string. zt$ name, za$ actual, ze$ expected.
60210 if za$=ze$ then zp=zp+1:print#1,"pass ";zt$:return
60220 zf=zf+1:print#1,"fail ";zt$;": got ";za$;", expected ";ze$:return
60900 rem write the summary and stop.
60910 print#1,"done";zp;"passed,";zf;"failed":close 1
60920 print "tests done":end
