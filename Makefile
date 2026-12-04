main: src/main.c lib/libcal.a
	gcc -Iinclude src/main.c -Llib -lcal -o main

lib/add.o: lib/add.c
	gcc -Iinclude -c lib/add.c -o lib/add.o

lib/sub.o: lib/sub.c
	gcc -Iinclude -c lib/sub.c -o lib/sub.o

lib/libcal.a: lib/add.o lib/sub.o
	ar rcs lib/libcal.a lib/add.o lib/sub.o

clean:
	rm -f lib/*.o lib/*.a main

.PHONY: clean
