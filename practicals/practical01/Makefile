CC = gcc
CFLAGS = -Wall -Wextra
TARGET = fcs_program
OBJECTS = main.o hello.o add.o

all: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJECTS)

main.o: main.c header.h
	$(CC) $(CFLAGS) -c main.c

hello.o: hello.c
	$(CC) $(CFLAGS) -c hello.c

add.o: add.c
	$(CC) $(CFLAGS) -c add.c

clean:
	rm -f $(OBJECTS) $(TARGET)

.PHONY: all clean
