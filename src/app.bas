10 print chr$(147);"laravel 64"
20 print:r$="":input "path";r$
30 if r$="exit" then print "bye":end
40 gosub 2000:gosub 3000:goto 20
100 nv=0:k$="name":w$="world":gosub 4600:t$="hello, [name]!":gosub 4000:return
200 nv=0:k$="list":w$="ada, linus":gosub 4600:t$="users: [list]":gosub 4000
210 return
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
4000 rem render a view. t$ template, n$() v$() nv values, o$ result.
4010 o$="":i=1
4020 if i>len(t$) then return
4030 h$=mid$(t$,i,1):if h$<>"[" then o$=o$+h$:i=i+1:goto 4020
4040 j=i+1
4050 if j<=len(t$) then if mid$(t$,j,1)<>"]" then j=j+1:goto 4050
4060 if j>len(t$) then o$=o$+mid$(t$,i):return
4070 q$=mid$(t$,i+1,j-i-1):h$=mid$(t$,i,j-i+1):if nv=0 then 4100
4080 for m=1 to nv:if n$(m)=q$ then h$=v$(m):m=nv
4090 next
4100 o$=o$+h$:i=j+1:goto 4020
4600 rem add a view value. k$ name, w$ value. up to 10 values.
4610 nv=nv+1:n$(nv)=k$:v$(nv)=w$:return
