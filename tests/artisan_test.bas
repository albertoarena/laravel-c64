1 goto 50000
50000 gosub 60000
50010 zt$="route:list is a command":r$="route:list":gosub 5000
50020 za=d:ze=1:gosub 60100
50030 ze$="/         1"+chr$(13)+"/users    2"+chr$(13)
50040 ze$=ze$+"/admin    3 guard"
50050 zt$="route:list output":za$=o$:gosub 60200
50100 zt$="about is a command":r$="about":gosub 5000:za=d:ze=1:gosub 60100
50110 zt$="about version":za$=left$(o$,24)
50120 ze$="laravel 64, version 1.0"+chr$(13):gosub 60200
50130 zt$="about memory line":za$=mid$(o$,25,13):ze$="free memory: "
50140 gosub 60200
50150 zt$="free memory above 0":za=f>0:ze=-1:gosub 60100
50160 zt$="free memory below 38912":za=f<38912:ze=-1:gosub 60100
50200 zt$="inspire is a command":r$="inspire":gosub 5000:za=d:ze=1
50210 gosub 60100:zk=0:zc=0:zs$=o$
50220 for zi=1 to 20:gosub 5000:zm=0:if o$<>zs$ then zc=1
50230 if o$="two letters are enough for a good name." then zm=1
50240 if o$="every goto has a reason. write it down." then zm=1
50250 if o$="38911 bytes free. spend them with care." then zm=1
50260 if o$="the cursor waits. so does your idea." then zm=1
50270 if o$="small programs fail in small ways." then zm=1
50280 if zm=0 then zk=zk+1
50290 next:zt$="inspire gives a known line":za=zk:ze=0:gosub 60100
50300 zt$="inspire changes the line":za=zc:ze=1:gosub 60100
50900 goto 60900
