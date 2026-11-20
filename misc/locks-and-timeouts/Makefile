PACKAGES = $(dir $(wildcard packages/*/src))

define pkg_targets
$(1)_all:
	$(MAKE) -C $(1)src all

all: $(1)_all

$(1)_clean:
	$(MAKE) -C $(1)src clean

clean: $(1)_clean

.PHONY: $(1)_all $(1)_clean
endef

$(foreach p,$(PACKAGES),$(eval $(call pkg_targets,$(p))))

all clean:
	@echo "$@ done"

reset:
	ncs --stop || true
	rm -rf state/* logs/* ncs-cdb/*

demo:
	./demo.sh

.PHONY: all clean reset demo
