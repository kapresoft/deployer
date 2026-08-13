# GIVEN: DEPLOYER_HOME from deployer-profile-helper.sh

alias w-helpme=_w_helpme
alias w-deployer-default="w-deployer --config ./dev/deployer-config.lua -v"
alias w-deployer-watch="w-deployer --config ./dev/deployer-config.lua -qw"

w-deployer() { INVOKED_AS=$funcstack[1] $DEPLOYER_HOME/bin/deployer.lua "$@"; }
w-sync-libs() { INVOKED_AS=$funcstack[1] ${DEPLOYER_HOME}/bin/sync-libs.lua "$@"; }
w-rel-clean() { INVOKED_AS=$funcstack[1] $DEPLOYER_HOME/bin/release-clean.sh "$@"; }

_w_helpme() {
    echo "Available WoW Scripts:"
    printf "  %-15s %s\n" "w-deployer        " "-> local wow deployer"
    printf "  %-15s %s\n" "w-sync-libs       " "-> pull local libs to a wow project"
    print  "Other commands:"
    printf "  %-15s %s\n" "w-rel-clean       " "-> perform a BigWigsMods packager release build (for dev addon package verification)"
    printf "  %-15s %s\n" "w-deployer-default" "-> run deployer with default settings"
    printf "  %-15s %s\n" "w-deployer-watch  " "-> run deployer with default settings (watch mode)"
}
