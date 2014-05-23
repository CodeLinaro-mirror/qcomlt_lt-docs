include ubuntu/ifc6410/Makefile

OUT=$(subst .textile,.html,$(TEXTILE))

all: $(OUT)

clean:
	rm -f $(OUT)

%.html: %.textile
	@echo "Processing $<"
	@python -c "import sys,textile; print textile.textile(sys.stdin.read())" < $<  > $@
