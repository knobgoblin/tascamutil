# Keep some terminal colours and effects here:
export DEFAULTFG="\e[39m"
export BLACK="\e[30m"
export RED="\e[31m"
export GREEN="\e[32m"
export YELLOW="\e[33m"
export BLUE="\e[34m"
export MAGENTA="\e[35m"
export CYAN="\e[36m"
export LTGREY="\e[37m"
export DKGREY="\e[90m"
export LTRED="\e[91m"
export LTGREEN="\e[92m"
export LTYELLOW="\e[93m"
export LTBLUE="\e[94m"
export LTMAGENTA="\e[95m"
export LTCYAN="\e[96m"
export WHITE="\e[97m"
export BKDEFAULT="\e[49m"
export BKBLACK="\e[40m"
export BOLD="\e[1m"
export DIM="\e[2m"
export UNDERLINED="\e[4m"
export BLINK="\e[5m"
export REVERSE="\e[7m"
export NC="\e[0m"

echo_coloured() {
  local colour=$1
  shift
  local message=$@
  local print_coloured="printf \"\${${colour}}$message$DEFAULTFG\""
  eval $print_coloured
  echo
}

echo_coloured_nolf() {
  local colour=$1
  shift
  local message=$@
  local print_coloured="printf \"\${${colour}}$message$DEFAULTFG\""
  eval $print_coloured
}

echo_debug() {
  if [[ $DEBUG =~ ^(t|T|y|Y|1) ]]
  then
    echo_coloured_nolf MAGENTA "DEBUG: "
    echo_coloured DKGREY $@
  fi
}

echo_error() {
  echo_coloured_nolf RED "ERROR: "
  echo_coloured BLACK $@
}

print_success() {
  echo -n "[ "
  echo_coloured_nolf GREEN OK
  echo " ]"
}

print_failure() {
  echo -n "[ "
  echo_coloured_nolf RED FAILED
  echo " ]"
}
