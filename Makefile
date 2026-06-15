# st - simple terminal
# See LICENSE file for copyright and license details.
.POSIX:

include config.mk

SRC = st.c x.c
OBJ = $(SRC:.c=.o)

all: st

config.h:
	cp config.def.h config.h

.c.o:
	$(CC) $(STCFLAGS) -c $<

st.o: config.h st.h win.h
x.o: arg.h config.h st.h win.h

$(OBJ): config.h config.mk

st: $(OBJ)
	$(CC) -o $@ $(OBJ) $(STLDFLAGS)

clean:
	rm -f drzst $(OBJ) drzst-$(VERSION).tar.gz

dist: clean
	mkdir -p drzst-$(VERSION)
	cp -R FAQ LEGACY TODO LICENSE Makefile README config.mk\
		config.def.h st.info drzst.1 arg.h st.h win.h $(SRC)\
		drzst-$(VERSION)
	tar -cf - drzst-$(VERSION) | gzip > drzst-$(VERSION).tar.gz
	rm -rf drzst-$(VERSION)

install: st
	mkdir -p $(DESTDIR)$(PREFIX)/bin
	cp -f st $(DESTDIR)$(PREFIX)/bin
	chmod 755 $(DESTDIR)$(PREFIX)/bin/drzst
	mkdir -p $(DESTDIR)$(MANPREFIX)/man1
	sed "s/VERSION/$(VERSION)/g" < drzst.1 > $(DESTDIR)$(MANPREFIX)/man1/drzst.1
	chmod 644 $(DESTDIR)$(MANPREFIX)/man1/drzst.1
	tic -sx st.info
	@echo Please see the README file regarding the terminfo entry of st.

uninstall:
	rm -f $(DESTDIR)$(PREFIX)/bin/drzst
	rm -f $(DESTDIR)$(MANPREFIX)/man1/drzst.1

.PHONY: all clean dist install uninstall
