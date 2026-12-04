1 goto 50000
50000 gosub 60000
50010 nv=0:k$="name":w$="ada":gosub 4600
50020 zt$="one value":t$="hello, [name]!":gosub 4000
50030 za$=o$:ze$="hello, ada!":gosub 60200
50040 zt$="no value":t$="hello":gosub 4000:za$=o$:ze$="hello":gosub 60200
50050 zt$="empty template":t$="":gosub 4000:za$=o$:ze$="":gosub 60200
50060 zt$="unknown name":t$="hi [who]":gosub 4000
50070 za$=o$:ze$="hi [who]":gosub 60200
50080 zt$="no closing bracket":t$="hi [name":gosub 4000
50090 za$=o$:ze$="hi [name":gosub 60200
50100 k$="city":w$="rome":gosub 4600
50110 zt$="two values":t$="[name] in [city]":gosub 4000
50120 za$=o$:ze$="ada in rome":gosub 60200
50130 zt$="same value twice":t$="[name], [name]":gosub 4000
50140 za$=o$:ze$="ada, ada":gosub 60200
50150 zt$="clear values":nv=0:t$="[name]":gosub 4000
50160 za$=o$:ze$="[name]":gosub 60200
50900 goto 60900
