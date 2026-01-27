#!/bin/bash
#############################################################################
#
# \brief run backup.sh for all subdirs
#
# \url https://github.com/RandomReaper/scripts
#
# Copyright (c) 2017-2026 Marc Pignat
# SPDX-License-Identifier: 	Apache-2.0
# License-Filename: LICENSE
#
# \env SIM when set to 1, will only echo commands (dry run)
# \env VERBOSE when set to 1 more verbose message
#
#############################################################################

SIM=${SIM:-"0"}

if [ "$SIM" != "0" ]; then
	SIM="echo"
else
	SIM=""
fi

BACKUP_SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

VERBOSE=${VERBOSE:-"0"}

shopt -s nullglob
DIRS=( ./*/ )

for i in "${DIRS[@]}"
do
  if [ "$VERBOSE" != "0" ]; then
    echo going into "$i"
  fi

  pushd "$i" || { echo "pushd $i failed"; exit 1; }
  export SIM="$SIM"
  export VERBOSE="$VERBOSE"
  $SIM "$BACKUP_SCRIPT_DIR"/backup.sh
  popd || { echo "popd failed"; exit 1; }
done
