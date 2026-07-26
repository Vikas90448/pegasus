CC=gcc
CFLAGS=-Wall -Wextra -std=c99
TARGETS=android ios

all: $(TARGETS)

android:
	$(CC) $(CFLAGS) src/android/pegasus_android.c -o build/pegasus_android

ios:
	$(CC) $(CFLAGS) src/ios/pegasus_ios.c -o build/pegasus_ios

clean:
	rm -rf build/*

install:
	cp build/* dist/

.PHONY: all clean install
