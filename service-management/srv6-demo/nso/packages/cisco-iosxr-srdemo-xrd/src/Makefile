all: fxs javac
.PHONY: all

include $(NCS_DIR)/src/ncs/build/include.ncs.mk
include package.mk

JDIR = java/src/$(shell echo $(JAVA_PACKAGE) | sed -e 's|\.|/|g')
SRC = $(wildcard yang/*.yang)
NFXS = ncsc-out/modules/fxs
FXS = $(SRC:yang/%.yang=$(NFXS)/%.fxs)
DIRS = ncsc-out ../load-dir
DIRS += ../shared-jar ../private-jar $(JDIR)
NED_ID_ARG = $(shell [ -x $(NCS_DIR)/support/ned-ncs-ned-id-arg ] && \
               $(NCS_DIR)/support/ned-ncs-ned-id-arg package-meta-data.xml.in)

DEV_TYPE := cli-ned
NCSC_EXTRA_FLAGS += --ncs-compilation-workers system

include $(NCS_DIR)/src/ncs/build/include.ncs-pkg.mk

javac: $(JDIR)/CliNed.java

$(JDIR)/CliNed.java: CliNed.java.in | $(DIRS)
	echo 'package $(JAVA_PACKAGE);' > $@
	cat CliNed.java.in >> $@

netsim:
	$(MAKE) -C ../netsim all
.PHONY: netsim

local-clean:
	rm -f $(PACKAGE_NAME)*.yang
.PHONY: local-clean

clean: local-clean
