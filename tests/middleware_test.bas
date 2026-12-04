1 goto 50000
50000 gosub 60000
50010 tk$="":zt$="public, no token":r$="/":gosub 2000:za=s:ze=200:gosub 60100
50020 zt$="guarded, no token":r$="/admin":gosub 2000:za=s:ze=403:gosub 60100
50030 zt$="body when blocked":za$=o$:ze$="":gosub 60200
50040 tk$="nope":zt$="wrong token":r$="/admin":gosub 2000:za=s:ze=403
50050 gosub 60100
50060 tk$="c64":zt$="right token":r$="/admin":gosub 2000:za=s:ze=200
50070 gosub 60100:zt$="body with token":za$=o$:ze$="admin: all good"
50080 gosub 60200
50100 tk$="":zt$="login is a command":r$="login c64":gosub 5000
50110 za=d:ze=1:gosub 60100
50120 zt$="login saves the token":za$=tk$:ze$="c64":gosub 60200
50130 zt$="login output":za$=o$:ze$="token saved":gosub 60200
50140 zt$="logout clears the token":r$="logout":gosub 5000:za$=tk$:ze$=""
50150 gosub 60200:zt$="logout output":za$=o$:ze$="token cleared":gosub 60200
50160 zt$="a path is not a command":r$="/admin":gosub 5000:za=d:ze=0
50170 gosub 60100
50900 goto 60900
