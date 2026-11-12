#!/bin/sh
set -eu
IFS="$(printf '\n\t')"
unset CDPATH
cd "$(dirname -- "$(readlink -e -- "$0")")" || exit 1

export STOPTIME=10000ns

entity=$(basename "$0" .sh)

../../../../util/sim.sh "$entity.vhd" \
../*.vhd ../../../../registers/*.vhd \
../../../../util/*.vhd ../../../fe/*.vhd \
../../../../util/quartus/*.vhd \
../sorter_common/*.vhd ../../FEB_mutrig/*.vhd \
../../../../a10_board/a10/swb/*.vhd ../../../../a10_board/a10/link/*.vhd \
../../../fe/util/*.vhd ../../../fe/util/quartus/*.vhd ../../../../a10/*.vhd
