VERSION = 0.0.1
SOURCES = $(wildcard */*/*.sql) $(wildcard misc/*.sql)
EXTENSION_SCRIPT = jitterbound--$(VERSION).sql
HEADER = header.sql

all: $(EXTENSION_SCRIPT)

$(EXTENSION_SCRIPT): $(SOURCES) $(HEADER)
	cp $(HEADER) $@
	echo >> $@
	$(foreach sql,$(SOURCES), ( cat $(sql); echo; ) >> $@;)

clean:
	rm $(EXTENSION_SCRIPT)

install: all
	$(MAKE) -f Makefile.PGXS install

.PHONY: all clean install
