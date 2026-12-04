1 goto 50000
50000 gosub 60000
50010 zt$="route /":r$="/":gosub 1000:za=c:ze=1:gosub 60100
50020 zt$="route /users":r$="/users":gosub 1000:za=c:ze=2:gosub 60100
50030 zt$="unknown route":r$="/nope":gosub 1000:za=c:ze=0:gosub 60100
50040 goto 60900
