all: fxs
	$(MAKE) -C ../netsim  all
.PHONY: all

# Include standard NCS examples build definitions and rules
include $(NCS_DIR)/src/ncs/build/include.ncs.mk

SRC = $(wildcard yang/*.yang)
FXS = $(SRC:yang/%.yang=ncsc-out/modules/fxs/%.fxs)
DIRS =  ncsc-out ../load-dir
NED_ID_ARG := $(shell [ -x ${NCS_DIR}/support/ned-ncs-ned-id-arg ] && \
               ${NCS_DIR}/support/ned-ncs-ned-id-arg package-meta-data.xml.in)

NCSCPATH   = $(YANGPATH:%=--yangpath %)
NCSC_EXTRA_FLAGS = --fail-on-warnings --ncs-compilation-workers system

DEV_TYPE := netconf

include $(NCS_DIR)/src/ncs/build/include.ncs-pkg.mk
