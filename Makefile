# required so that further += assignment are immediate, not defered...
TEXTILE:=
include ubuntu/boards/snapdragon/Makefile
include vars.mk

HTML=$(subst .textile,.html,$(TEXTILE))

textile: $(TEXTILE)
html: $(HTML)

clean:
	rm -f $(HTML) $(TEXTILE)

.PRECIOUS: %.textile
%.html: %.textile
	@echo "Converting $< to $@"
	@python -c "import sys,textile; print textile.textile(sys.stdin.read())" < $<  > $@

%.textile: %.textile.in vars.mk Makefile
	@echo "Processing $< to $@"
	@cp $< $@
	@perl -p -e 's/##(\w+)##/$$ENV{$$1}/eg' < $< > $@
