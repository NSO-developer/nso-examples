all: local-javac
	cd ../netsim && $(MAKE) all
.PHONY: all

# Include standard NCS examples build definitions and rules
include $(NCS_DIR)/src/ncs/build/include.ncs.mk

JAVA_PACKAGE = com.tailf.examples.router
JDIR = $(shell echo $(JAVA_PACKAGE) | sed 's/\./\//g')

NS  = namespaces

JFLAGS = --java-disable-prefix \
         --exclude-enums \
         --fail-on-warnings \
         --java-package $(JAVA_PACKAGE).$(NS) \
         --emit-java java/src/$(JDIR)/$(NS)

DIRS = ncsc-out ../load-dir ../private-jar ../shared-jar \
       java/src java/src/$(JDIR)/$(NS)

SRC = $(wildcard yang/*.yang)
FXS = $(SRC:yang/%.yang=ncsc-out/modules/fxs/%.fxs)
DIRS = ncsc-out ../load-dir ../shared-jar ../private-jar \
       java/src java/src/$(JDIR)/$(NS)
NED_ID_ARG = $(shell [ -x ${NCS_DIR}/support/ned-ncs-ned-id-arg ] && \
               ${NCS_DIR}/support/ned-ncs-ned-id-arg package-meta-data.xml.in)

DEV_TYPE := netconf
NCSC_EXTRA_FLAGS += --ncs-compilation-workers system

local-javac: javac $(DIRS)
	cp java/build/jar/*-ns.jar ../shared-jar
	cp java/build/jar/*.jar ../private-jar
.PHONY: local-javac

include $(NCS_DIR)/src/ncs/build/include.ncs-pkg.mk
