BREW ?= /opt/homebrew
CFLAGS = -std=c11 -Wall -Wextra -O2 -I$(BREW)/include
LDFLAGS = -L$(BREW)/lib -lusb-1.0

rtltest: mac_test.c rtl8152.c rtl8152.h
	$(CC) $(CFLAGS) -o $@ mac_test.c rtl8152.c $(LDFLAGS)

clean:
	rm -f rtltest
