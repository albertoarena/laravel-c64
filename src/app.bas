10 print chr$(147);"laravel 64"
20 print:r$="":input "path";r$
30 if r$="exit" then print "bye":end
40 gosub 2000:gosub 3000:goto 20
100 o$="hello, world!":return
200 o$="users: ada, linus":return
900 data "/",1,"/users",2,"*",0
1000 rem route lookup. r$ path, c controller (0 if not found).
1010 restore
1020 read p$,c:if p$="*" then return
1030 if p$<>r$ then 1020
1040 return
2000 rem handle a request. r$ path, s status, o$ body.
2010 o$="":gosub 1000:if c=0 then s=404:return
2020 s=200:on c gosub 100,200:return
3000 rem print the response. s status, o$ body.
3010 if s=200 then print "200 ok"
3020 if s=404 then print "404 not found"
3030 if o$<>"" then print o$
3040 return
