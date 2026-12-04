10 print chr$(147);"laravel 64"
20 r$="/":gosub 1000
30 if c=0 then print "404 not found":end
40 on c gosub 100,200
50 end
100 print "200 ok":print "hello, world!":return
200 print "200 ok":print "users: ada, linus":return
900 data "/",1,"/users",2,"*",0
1000 rem route lookup. r$ path, c controller (0 if not found).
1010 restore
1020 read p$,c:if p$="*" then return
1030 if p$<>r$ then 1020
1040 return
