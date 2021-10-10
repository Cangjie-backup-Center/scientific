uniform: uniform.cj
	cjc uniform.cj -o uniform

asa111: asa111/asa111.c asa111/asa111.h
	gcc asa111.c -o asa111/asa111.o

normal: asa111/asa111.o normal.cj
	cjc asa111/asa111.o normal.cj -o normal

clear:
	rm -rf *.o *.cjo
