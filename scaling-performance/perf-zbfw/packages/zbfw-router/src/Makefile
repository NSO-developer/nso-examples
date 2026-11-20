all: fxs
	cd ../netsim && $(MAKE) all
.PHONY: all

# Include standard NCS examples build definitions and rules
include $(NCS_DIR)/src/ncs/build/include.ncs.mk

DIRS = ncsc-out ../load-dir

FXS = $(SRC:yang/%.yang=ncsc-out/modules/fxs/%.fxs)
DIRS = ncsc-out ../load-dir
NED_ID_ARG = $(shell [ -x ${NCS_DIR}/support/ned-ncs-ned-id-arg ] && \
               ${NCS_DIR}/support/ned-ncs-ned-id-arg package-meta-data.xml.in)

DEV_TYPE := netconf
NCSC_EXTRA_FLAGS += --ncs-compilation-workers system

include $(NCS_DIR)/src/ncs/build/include.ncs-pkg.mk
