#!/usr/bin/env bash
set -eu

RED='\033[0;31m'
GREEN='\033[0;32m'
PURPLE='\033[0;35m'
NC='\033[0m'
NONINTERACTIVE=${NONINTERACTIVE-}

pause() {
    if [ -z "$NONINTERACTIVE" ]; then
        printf "%b" "${RED}##### Press any key to continue or ctrl-c to exit\\n${NC}"
        read -n 1 -s -r
    fi
}

printf "\\n${GREEN}##### XML compliance templates demo\\n${NC}"
printf "${PURPLE}##### Reset\n${NC}"
set +e
make stop
set -e
make clean

printf "\n${GREEN}##### Running the example\n${NC}"
pause
printf "${PURPLE}##### Setup the environment\n${NC}"
make all

printf "\n\n${PURPLE}##### Start the simulated network and NSO\n${NC}"
make start

printf "${PURPLE}##### Show package-owned and standalone templates\\n${NC}"
pause
ncs_cli -n -u admin -C <<EOF
show compliance xml-templates template | nomore
show packages package hardening-checks compliance-templates | nomore
EOF

printf "\\n${PURPLE}##### Run the package-owned hardening check directly\\n${NC}"
pause
ncs_cli -n -u admin -C <<EOF
compliance xml-templates check template-name hardening-baseline all-devices
EOF

printf "\\n${PURPLE}##### Run the standalone load-path check directly\\n${NC}"
pause
ncs_cli -n -u admin -C <<EOF
compliance xml-templates check template-name site-password-policy all-devices
EOF

printf "\\n${PURPLE}##### Add both XML templates to a persisted compliance report\\n${NC}"
pause
ncs_cli -n -u admin -C <<EOF
config
compliance reports report hardening-audit device-check all-devices current-out-of-sync false
compliance reports report hardening-audit device-check xml-template hardening-baseline
compliance reports report hardening-audit device-check xml-template site-password-policy
commit
top
compliance reports report hardening-audit run outformat text
do show compliance report-results | nomore
EOF

printf "\\n${PURPLE}##### Fix the non-compliant configuration for ios0\\n${NC}"
pause
ncs_cli -n -u admin -C <<EOF
config
devices device ios0 config
ios:service password-encryption
ios:interface GigabitEthernet 0/1 ip unreachables false
ios:interface GigabitEthernet 0/2 ip unreachables false
commit
top
EOF

printf "\n\n${PURPLE}##### Re-run the package compliance check\n${NC}"
pause
ncs_cli -n -u admin -C <<EOF
compliance xml-templates check template-name hardening-baseline device [ ios0 ]
EOF

printf "\n\n${PURPLE}##### Re-run the stand-alone compliance check\n${NC}"
pause
ncs_cli -n -u admin -C <<EOF
compliance xml-templates check template-name site-password-policy device [ ios0 ]
EOF

printf "\\n${GREEN}##### Cleanup\\n${NC}"
if [ -z "$NONINTERACTIVE" ]; then
    pause

    printf "${PURPLE}##### Stop NSO and the netsim devices\n${NC}"
    make stop

    printf "\n${GREEN}##### Reset the example to its original files\n${NC}"
    pause
    make clean
fi

printf "${GREEN}##### Done!\\n${NC}"
