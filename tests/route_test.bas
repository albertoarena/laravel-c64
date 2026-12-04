1 goto 50000
50000 gosub 60000
50010 zt$="route /":r$="/":gosub 1000:za=c:ze=1:gosub 60100
50020 zt$="route /users":r$="/users":gosub 1000:za=c:ze=2:gosub 60100
50030 zt$="unknown route":r$="/nope":gosub 1000:za=c:ze=0:gosub 60100
50040 zt$="guard of /":r$="/":gosub 1000:za=g:ze=0:gosub 60100
50050 zt$="guard of /admin":r$="/admin":gosub 1000:za=g:ze=1:gosub 60100
50100 zt$="status of /":r$="/":gosub 2000:za=s:ze=200:gosub 60100
50110 zt$="body of /":za$=o$:ze$="hello, world!":gosub 60200
50120 zt$="status of /users":r$="/users":gosub 2000:za=s:ze=200:gosub 60100
50130 zt$="body of /users":za$=o$:ze$="users: ada, linus":gosub 60200
50140 zt$="status of unknown":r$="/nope":gosub 2000:za=s:ze=404:gosub 60100
50150 zt$="body of unknown":za$=o$:ze$="":gosub 60200
50900 goto 60900
