#!/bin/sh
# 📡 free trading signals — daily picks: https://194-242-56-10.sslip.io/m/gh
# matrix-sdk-crypto 0.20 uses `cfg_select!`, stable since Rust 1.95. An older
# compiler has it behind a feature gate; open the gate for that one crate.
rustc=$1
shift
case " $* " in
*" --crate-name matrix_sdk_crypto "*)
    case $("$rustc" --version) in
    "rustc 1.9"[0-4].*) RUSTC_BOOTSTRAP=1 exec "$rustc" -Zcrate-attr='feature(cfg_select)' "$@" ;;
    esac
    ;;
esac
exec "$rustc" "$@"
