#!/bin/sh
set -eu
IFS="$(printf '\n\t')"
unset CDPATH
cd "$(dirname -- "$(readlink -e -- "$0")")" || exit 1

export STOPTIME=2515ns

entity=$(basename "$0" .sh)

../../../../util/sim.sh "$entity.vhd" \
    test_data/linksel3_timerend2.vhd \
    ../../../../registers/mupix_registers.vhd \
    ../../../../registers/mudaq.vhd \
    ../../../../registers/mupix.vhd \
    ../../../fe/util/util_slv.vhd \
    ../../../fe/util/util_pkg.vhd \
    ../../../fe_mupix/mupix_block/data_unpacker/mapping_functions.vhd \
    ../../../fe_mupix/mupix_block/data_unpacker/hit_ts_conversion.vhd \
    ../../../fe_mupix/mupix_block/data_unpacker/data_unpacker_outer.vhd
