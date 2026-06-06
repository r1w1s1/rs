PROG = rs
SRCS = rs.c utf8.c
OBJS = $(SRCS:.c=.o)
MAN = rs.1

PREFIX ?= /usr/local
BINDIR ?= $(PREFIX)/bin
MANDIR ?= $(PREFIX)/share/man
INSTALL ?= install

CC ?= cc
CFLAGS ?= -O2 -Wall -Wextra -Werror -std=c11

all: $(PROG)

install: $(PROG)
	$(INSTALL) -d $(DESTDIR)$(BINDIR)
	$(INSTALL) -m 755 $(PROG) $(DESTDIR)$(BINDIR)/$(PROG)
	$(INSTALL) -d $(DESTDIR)$(MANDIR)/man1
	$(INSTALL) -m 644 $(MAN) $(DESTDIR)$(MANDIR)/man1/$(MAN)

$(PROG): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $(OBJS) $(LDLIBS)

.c.o:
	$(CC) $(CPPFLAGS) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(PROG) $(OBJS)

.PHONY: all install clean
