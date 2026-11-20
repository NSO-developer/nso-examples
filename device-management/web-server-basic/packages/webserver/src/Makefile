all: fxs javac
	 $(MAKE) -C ../netsim all
.PHONY: all

# Include standard NCS examples build definitions and rules
include $(NCS_DIR)/src/ncs/build/include.ncs.mk

JAVA_PACKAGE = com.example.websiteservice.webserver
JDIR := $(shell echo $(JAVA_PACKAGE) | sed 's/\./\//g')

NS  = namespaces

JFLAGS = --java-disable-prefix                \
         --exclude-enums                      \
         --fail-on-warnings                   \
         --java-package $(JAVA_PACKAGE).$(NS) \
         --emit-java java/src/$(JDIR)/$(NS)

NOREVSRC = yang/notif.yang yang/sys.yang yang/webserver.yang
FXS = $(NOREVSRC:yang/%.yang=ncsc-out/modules/fxs/%.fxs)
FXS += ncsc-out/modules/fxs/interfaces.fxs
DIRS = ncsc-out ../load-dir ../shared-jar ../private-jar \
       java/src java/src/$(JDIR)/$(NS)
NED_ID_ARG := $(shell [ -x ${NCS_DIR}/support/ned-ncs-ned-id-arg ] && \
               ${NCS_DIR}/support/ned-ncs-ned-id-arg package-meta-data.xml.in)

## We choose to do the revision compilation of the interfaces module
## here, the same module also occurs in the 'lb' package

IFREVS = yang/interfaces@2006-11-05.yang yang/interfaces@2009-12-06.yang

# Only the target for package-meta-data.xml is reused from this include for now
# and the target for $(DIRS)
NCS_PKG_NO_BUNDLE := true
include $(NCS_DIR)/src/ncs/build/include.ncs-pkg.mk

fxs: $(FXS)
.PHONY: fxs

## a module with two different revisions
ncsc-out/modules/fxs/interfaces.fxs:	$(IFREVS) | $(DIRS)
	set -e;                                   \
	for target in $(IFREVS); do               \
	    $(NCSC) --ncs-compile-module $$target \
	    --ncs-device-dir ncsc-out             \
	    --ncs-device-type netconf             \
	    $(NED_ID_ARG);                        \
	done
	cp $@ ../load-dir
	$(NCSC) $(JFLAGS)/interfaces.java $@

ncsc-out/modules/fxs/%.fxs:	yang/%.yang | $(DIRS)
	$(NCSC) --ncs-compile-module $<      \
	        --ncs-device-dir ncsc-out    \
	        --ncs-device-type netconf    \
	        $(NED_ID_ARG) &&             \
	cp $@ ../load-dir; \
	$(NCSC) $(JFLAGS)/$*.java $@
