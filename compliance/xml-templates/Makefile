# NED packages used by the simulated network
NED_STORE = $(NCS_DIR)/examples.ncs/common/packages
CHECK_PACKAGE = package-store/hardening-checks

NETWORK = \
	create-network $(NED_STORE)/cisco-ios-netsim-cli-1.0   1 ios \
	create-network $(NED_STORE)/cisco-iosxr-netsim-cli-1.0 1 xr-cli \
	create-network $(NED_STORE)/cisco-iosxr-netsim-nc-1.0  1 xr-nc \
	create-network $(NED_STORE)/router-nc-1.0              1 router-10 \
	create-network $(NED_STORE)/router-nc-1.1              1 router-11

all: packages netsim ncs
.PHONY: all

packages:
	$(MAKE) -C $(NED_STORE)/cisco-ios-netsim-cli-1.0/src all
	$(MAKE) -C $(NED_STORE)/cisco-iosxr-netsim-cli-1.0/src all
	$(MAKE) -C $(NED_STORE)/cisco-iosxr-netsim-nc-1.0/src all
	$(MAKE) -C $(NED_STORE)/router-nc-1.0/src all
	$(MAKE) -C $(NED_STORE)/router-nc-1.1/src all
.PHONY: packages

netsim:
	ncs-netsim --dir $@ $(NETWORK)
	cp initial_data/ios.xml netsim/ios/ios0/cdb
	cp initial_data/iosxr.xml netsim/xr-cli/xr-cli0/cdb
	cp initial_data/iosxr.xml netsim/xr-nc/xr-nc0/cdb
	cp initial_data/router.xml netsim/router-10/router-100/cdb
	cp initial_data/router.xml netsim/router-11/router-110/cdb
.PHONY: netsim

ncs: packages netsim
	ncs-setup --package $(NED_STORE)/cisco-ios-netsim-cli-1.0 \
		--package $(NED_STORE)/cisco-iosxr-netsim-cli-1.0 \
		--package $(NED_STORE)/cisco-iosxr-netsim-nc-1.0 \
		--package $(NED_STORE)/router-nc-1.0 \
		--package $(NED_STORE)/router-nc-1.1 \
		--package $(CHECK_PACKAGE) --netsim-dir netsim --dest ncs-run
	ncs-netsim ncs-xml-init > ncs-run/ncs-cdb/netsim_devices_init.xml
	# Keep this template outside a package to demonstrate the load-path option.
	sed -i.bak 's#</load-path>#  <templates-dir><compliance>$(CURDIR)/site-templates</compliance></templates-dir></load-path>#' ncs-run/ncs.conf
.PHONY: ncs

start:
	ncs-netsim start
	(cd ncs-run && ncs)
	ncs_cmd -u admin -c 'maction /devices/sync-from'
.PHONY: start

istart:
	ncs-netsim start
	(cd ncs-run && ncs -i)
	ncs_cmd -u admin -c 'maction /devices/sync-from'
.PHONY: istart

stop:
	-ncs-netsim stop
	-ncs --stop
.PHONY: stop

clean:
	rm -rf netsim ncs-run
	rm -rf bin
.PHONY: clean

demo:
	./demo.sh
.PHONY: demo
