all:	fxs
	$(MAKE) -C ../netsim  all
.PHONY: all

# Include standard NCS examples build definitions and rules
include $(NCS_DIR)/src/ncs/build/include.ncs.mk

SRC = $(wildcard yang/*.yang)
FXS = $(SRC:yang/%.yang=ncsc-out/modules/fxs/%.fxs)
DIRS =  ncsc-out ../load-dir
NCSC_EXTRA_FLAGS += --ncs-skip-template --fail-on-warnings \
                    --ncs-compilation-workers system
NED_ID_ARG = $(shell [ -x ${NCS_DIR}/support/ned-ncs-ned-id-arg ] && \
               ${NCS_DIR}/support/ned-ncs-ned-id-arg package-meta-data.xml.in)

## Uncomment and patch the line below if you have a dependency to
## other YANG files
YANGPATH += $(NCS_DIR)/netsim/confd/src/confd/yang
NCSCPATH   = $(YANGPATH:%=--yangpath %)

DEV_TYPE := netconf

include $(NCS_DIR)/src/ncs/build/include.ncs-pkg.mk
