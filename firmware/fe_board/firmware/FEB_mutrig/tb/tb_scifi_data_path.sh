#!/bin/sh
set -eu
IFS="$(printf '\n\t')"
unset CDPATH
cd "$(dirname -- "$(readlink -e -- "$0")")" || exit 1

export STOPTIME=20ns

entity=$(basename "$0" .sh)

../../../../util/sim.sh "$entity.vhd" \
../*.vhd ../dummys/*.vhd ../../../../registers/*.vhd \
../../../../util/*.vhd ../../../fe_scifi/scifi_path.vhd \
../../FEB_common/*.vhd ../mutrig_datapath/source/*.vhd ../../../fe/*.vhd \
../../../../util/quartus/*.vhd ../framebuilder_mux/*.vhd \
../frame_rcv/*.vhd ../prbs_dec/source/*.vhd ../../FEB_common/lvds/*.vhd \
../../../fe_scifi/scifi_path.vhd ../lapse/vhd/*.vhd \
../CC_recalculation/vhd/*.vhd ../../FEB_common/sorter_common/*.vhd ../../FEB_common/sorter_common/*.vhd \
../channelmux/vhd/*.vhd ../lvds/*.vhd \
../../../../a10_board/a10/swb/*.vhd ../../../../a10_board/a10/link/*.vhd \
../../../fe/util/*.vhd ../../../fe/util/quartus/*.vhd ../../../../a10_board/a10/*.vhd
