JDIR = $(shell echo $(JAVA_PACKAGE) | sed 's/\./\//g')

NS  ?= namespaces

JFLAGS = --java-disable-prefix \
         --exclude-enums \
         --fail-on-warnings \
         --java-package $(JAVA_PACKAGE).$(NS) \
         --emit-java java/src/$(JDIR)/$(NS)

SRC_ANN = $(wildcard yang/*-ann.yang)
SRC = $(filter-out $(SRC_ANN),$(wildcard yang/*.yang))
FXS = $(SRC:yang/%.yang=../load-dir/%.fxs)

all:	javac

define ann_flag
$(if $(findstring $(1)$(2)-ann.yang,$(SRC_ANN)),-a $(1)$(2)-ann.yang)
endef

../load-dir/%.fxs:	yang/%.yang
	$(NCSC) $(call ann_flag,$(dir $<),$*) $(YANGPATH) -c -o $@ $<
	$(NCSC) $(JFLAGS)/$*.java $@

# Include standard NCS examples build definitions and rules
include $(NCS_DIR)/src/ncs/build/include.ncs.mk

fxs:	$(FXS)

javac: fxs
	cd java && ant -q all

clean:
	rm -rf  ../load-dir/*
	rm -f ../*jar/*.jar
	cd java && ant -q clean || true
	rm -f java/src/$(JDIR)/$(NS)/*.java

.PHONY: all fxs javac clean
