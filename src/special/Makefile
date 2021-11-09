besselj: besselj/besselj.c besselj/besselj.h
	gcc besselj.c -o besselj/besselj.o

special: besselj/besselj.o special.cj
	cjc besselj/besselj.o special.cj -o special

clear:
	rm -rf *.o *.cjo
