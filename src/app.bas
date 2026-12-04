10 print chr$(147);"laravel 64":x=rnd(-ti)
20 print:print "path? ";:gosub 6000
30 if r$="exit" then print "bye":end
40 gosub 5000:if d=1 then print o$:goto 20
50 gosub 2000:gosub 3000:goto 20
100 nv=0:k$="name":w$="world":gosub 4600:t$="hello, [name]!":gosub 4000:return
200 nv=0:k$="list":w$="ada, linus":gosub 4600:t$="users: [list]":gosub 4000
210 return
300 nv=0:t$="admin: all good":gosub 4000:return
900 rem route table: path, controller, guard (1 needs the token).
910 data "/",1,0,"/users",2,0,"/admin",3,1,"*",0,0
920 rem inspire lines: the count, then the lines. 39 characters at most.
930 data 5,"two letters are enough for a good name."
940 data "every goto has a reason. write it down."
950 data "38911 bytes free. spend them with care."
960 data "the cursor waits. so does your idea."
970 data "small programs fail in small ways."
1000 rem route lookup. r$ path, c controller (0 if not found), g guard.
1010 restore
1020 read p$,c,g:if p$="*" then return
1030 if p$<>r$ then 1020
1040 return
2000 rem handle a request. r$ path, s status, o$ body.
2010 o$="":gosub 1000:if c=0 then s=404:return
2020 gosub 2500:if s=403 then return
2030 s=200:on c gosub 100,200,300:return
2500 rem middleware. g guard, tk$ token. s=403 blocks the request.
2510 s=0:if g=1 and tk$<>"c64" then s=403
2520 return
3000 rem print the response. s status, o$ body.
3010 if s=200 then print "200 ok"
3020 if s=403 then print "403 forbidden"
3030 if s=404 then print "404 not found"
3040 if o$<>"" then print o$
3050 return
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
5000 rem commands. r$ input. d=1 if r$ is a command, o$ output.
5010 d=1
5020 if left$(r$,6)="login " then tk$=mid$(r$,7):o$="token saved":return
5030 if r$="logout" then tk$="":o$="token cleared":return
5040 if r$="route:list" then 5100
5050 if r$="about" then 5200
5060 if r$="inspire" then 5300
5070 d=0:return
5100 rem route:list. o$ one line for each route.
5110 o$="":restore
5120 read p$,c,g:if p$="*" then return
5130 if o$<>"" then o$=o$+chr$(13)
5140 o$=o$+p$:if len(p$)<10 then o$=o$+left$("          ",10-len(p$))
5150 o$=o$+mid$(str$(c),2):if g=1 then o$=o$+" guard"
5160 goto 5120
5200 rem about. o$ version and free memory, f free bytes.
5210 f=fre(0):if f<0 then f=f+65536
5220 o$="laravel 64, version 0.5"+chr$(13)+"free memory: "
5230 o$=o$+mid$(str$(f),2)+" bytes":return
5300 rem inspire. o$ one line from the list, at random.
5310 restore
5320 read p$,c,g:if p$<>"*" then 5320
5330 read n:k=int(rnd(1)*n)+1
5340 for m=1 to k:read o$:next:return
6000 rem read a line with get. input stops at ":" and ",". r$ line.
6010 r$="":poke 204,0
6020 get h$:if h$="" then 6020
6030 if h$=chr$(13) then poke 204,1:poke 207,0:print " ":return
6040 if h$<>chr$(20) or r$="" then 6060
6050 r$=left$(r$,len(r$)-1):print h$;:goto 6020
6060 if h$>=" " and len(r$)<33 then r$=r$+h$:print h$;
6070 goto 6020
