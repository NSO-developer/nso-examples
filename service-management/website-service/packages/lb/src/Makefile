all: fxs javac
	: # The revision compiled version is loaded by the
	: # website package
	$(MAKE) -C ../netsim all
.PHONY: all

# Include standard NCS examples build definitions and rules
include $(NCS_DIR)/src/ncs/build/include.ncs.mk

JAVA_PACKAGE = com.example.websiteservice.lb
JDIR = $(shell echo $(JAVA_PACKAGE) | sed 's/\./\//g')

NS  = namespaces

JFLAGS = --java-disable-prefix                \
         --exclude-enums                      \
         --fail-on-warnings                   \
         --java-package $(JAVA_PACKAGE).$(NS) \
         --emit-java java/src/$(JDIR)/$(NS)

SRC  = $(wildcard yang/*.yang)
FXS  = ncsc-out/modules/fxs/lb.fxs
DIRS = ncsc-out ../load-dir ../shared-jar ../private-jar \
       java/src java/src/$(JDIR)/$(NS)
NED_ID_ARG = $(shell [ -x ${NCS_DIR}/support/ned-ncs-ned-id-arg ] && \
               ${NCS_DIR}/support/ned-ncs-ned-id-arg package-meta-data.xml.in)

DEV_TYPE := netconf
NCSC_EXTRA_FLAGS += --ncs-compilation-workers system

include $(NCS_DIR)/src/ncs/build/include.ncs-pkg.mk
