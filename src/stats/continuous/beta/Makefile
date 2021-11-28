make: co cj clean

cj:
	cjc ../thirdParty/rnglib/rnglib.o ../thirdParty/pdflib/pdflib.o ../thirdParty/ranlib/ranlib.o  beta.cj -o beta

co:
	gcc -c ../thirdParty/rnglib/rnglib.c -o ../thirdParty/rnglib/rnglib.o
	gcc -c ../thirdParty/pdflib/pdflib.c -o ../thirdParty/pdflib/pdflib.o
	gcc -c ../thirdParty/ranlib/ranlib.c -o ../thirdParty/ranlib/ranlib.o

clean:
	rm -rf ../thirdParty/*/*.o 
	rm -rf *.cjo