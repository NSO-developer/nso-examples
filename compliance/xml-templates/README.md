XML Compliance Templates
========================

This example demonstrates XML compliance templates using practical router
hardening checks. It shows how to keep checks in version control, select the
configuration for different NED IDs in one template, express aggregate rules
with XPath assertions, and manage templates as either a package or a
standalone load-path directory.

The lab contains one Cisco IOS device, one Cisco IOS XR CLI device, one
Cisco IOS XR NETCONF device, and one router device for each of the
`router-nc-1.0` and `router-nc-1.1` NED versions. The IOS XR CLI and NETCONF
checks share a template branch, and the two router NED versions share another
branch, which illustrates how one template can support multiple NED IDs and
versions that expose the same device model.

Running the example
-------------------

Run the complete walkthrough with:

    make demo

The initial device configuration is deliberately non-compliant. The direct
checks therefore produce violations and show the failed assertion for the IOS
interfaces. The report run stores the same results in the compliance report
database.

Template locations and package management
------------------------------------------

`package-store/hardening-checks` is a minimal NSO package. Its
`package-meta-data.xml` declares the NED families supported by the templates,
and its `templates/hardening.xml` file is discovered automatically when the
package is loaded. The package metadata also limits template schema resolution
to the declared NED IDs.

Inspect the loaded templates and package ownership:

    show compliance xml-templates template
    show packages package hardening-checks

The `hardening-baseline` entry reports `hardening-checks` in its package field.
The `site-password-policy` entry is loaded from `site-templates`, which is
added to `ncs.conf` by the Makefile, so its package field is empty.

The two management workflows are:

    packages reload
    compliance xml-templates reload

`packages reload` reloads package-owned templates along with packages.
`compliance xml-templates reload` reloads templates found through the
standalone compliance load-path.

NED-specific branches
---------------------

`templates/hardening.xml` uses `if-ned-id` to select the IOS configuration
tree, an IOS XR configuration tree, and the shared router configuration tree.
The IOS XR branch accepts both `cisco-iosxr-netsim-cli-1.0` and
`cisco-iosxr-netsim-nc-1.0`. The router branch explicitly accepts both
`router-nc-1.0` and `router-nc-1.1`. Namespace matching alone is not enough
when a template needs to distinguish NED IDs or NED versions, so the branch
makes that choice explicit.

The checks include password encryption, console timeout, and ICMP unreachable
protection on IOS, time zone and time-to-live hardening on
IOS XR, and a two-server NTP policy on the versioned router NEDs. Values
are regular expressions, as with CDB based compliance templates.

Assertions for aggregate rules
------------------------------

The IOS branch counts all configured GigabitEthernet interfaces and all of the
interfaces with `ip/unreachables` set to `false`:

    <?set interface_count = {count(./GigabitEthernet)}?>
    <?set protected_count = {count(./GigabitEthernet[ip/unreachables = 'false'])}?>
    <?assert {$interface_count = $protected_count}
     Every configured GigabitEthernet interface must disable ICMP unreachables?>

This is an aggregate policy check: it cannot be represented by a CDB
compliance template, which can only compare configured paths and values.
Here we record a boolean XPath assertion with an error message.

Using XML templates in a report
-------------------------------

XML templates can be run directly:

    compliance xml-templates check template-name hardening-baseline all-devices

They can also be attached to a compliance report. The demo configures both
templates under `device-check/xml-template` and runs the report, so the
violations and failed assertions are persisted with the other report results.

Further reading
---------------

+ NSO Operation & Usage Guide: Compliance Reporting
+ `package-store/hardening-checks/templates/hardening.xml`
+ `site-templates/site-password-policy.xml`
+ The `demo.sh` script
