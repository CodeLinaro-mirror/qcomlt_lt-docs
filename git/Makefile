DIRS=kernel lk

.PHONY : $(DIRS)

all: $(DIRS)

$(DIRS):
	@echo Update $@ readme
	cat $@/readme | ssh git.linaro.org readme landing-teams/working/qualcomm/$@ set
