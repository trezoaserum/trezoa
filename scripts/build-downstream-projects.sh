#!/usr/bin/env bash
#
# Builds known downstream projects against local trezoa source
#

set -e
cd "$(dirname "$0")"/..
source ci/_
source scripts/read-cargo-variable.sh

solana_ver=$(readCargoVariable version sdk/Cargo.toml)
solana_dir=$PWD
cargo="$solana_dir"/cargo
cargo_build_bpf="$solana_dir"/cargo-build-bpf
cargo_test_bpf="$solana_dir"/cargo-test-bpf

mkdir -p target/downstream-projects
cd target/downstream-projects

update_solana_dependencies() {
  declare tomls=()
  while IFS='' read -r line; do tomls+=("$line"); done < <(find "$1" -name Cargo.toml)

  sed -i -e "s#\(trezoa-program = \"\)[^\"]*\(\"\)#\1$solana_ver\2#g" "${tomls[@]}" || return $?
  sed -i -e "s#\(trezoa-sdk = \"\).*\(\"\)#\1$solana_ver\2#g" "${tomls[@]}" || return $?
  sed -i -e "s#\(trezoa-sdk = { version = \"\)[^\"]*\(\"\)#\1$solana_ver\2#g" "${tomls[@]}" || return $?
  sed -i -e "s#\(trezoa-client = \"\)[^\"]*\(\"\)#\1$solana_ver\2#g" "${tomls[@]}" || return $?
  sed -i -e "s#\(trezoa-client = { version = \"\)[^\"]*\(\"\)#\1$solana_ver\2#g" "${tomls[@]}" || return $?
}

patch_crates_io() {
  cat >> "$1" <<EOF
[patch.crates-io]
trezoa-client = { path = "$solana_dir/client" }
trezoa-program = { path = "$solana_dir/sdk/program" }
trezoa-sdk = { path = "$solana_dir/sdk" }
EOF
}

example_helloworld() {
  (
    set -x
    rm -rf example-helloworld
    git clone https://github.com/trezoa-team/example-helloworld.git
    cd example-helloworld

    update_solana_dependencies src/program-rust
    patch_crates_io src/program-rust/Cargo.toml
    echo "[workspace]" >> src/program-rust/Cargo.toml

    $cargo_build_bpf \
      --manifest-path src/program-rust/Cargo.toml

    # TODO: Build src/program-c/...
  )
}

tpl() {
  (
    set -x
    rm -rf tpl
    git clone https://github.com/trezoa-team/trezoa-program-library.git tpl
    cd tpl

    ./patch.crates-io.sh "$solana_dir"

    $cargo build

    # Generic `cargo test`/`cargo test-bpf` disabled due to BPF VM interface changes between Trezoa 1.4
    # and 1.5...
    #$cargo test
    #$cargo_test_bpf

    $cargo_test_bpf --manifest-path token/program/Cargo.toml
    $cargo_test_bpf --manifest-path associated-token-account/program/Cargo.toml
    $cargo_test_bpf --manifest-path feature-proposal/program/Cargo.toml
  )
}

serum_dex() {
  (
    set -x
    rm -rf serum-dex
    git clone https://github.com/trezoa-serum/serum-dex.git
    cd serum-dex
    # TODO: Remove next line and debug build failure
    git checkout 937e26da947ff04047b5dd1bde0939e000534429

    update_solana_dependencies .
    patch_crates_io Cargo.toml
    patch_crates_io dex/Cargo.toml
    echo "[workspace]" >> dex/Cargo.toml

    $cargo build

    $cargo_build_bpf \
      --manifest-path dex/Cargo.toml --no-default-features --features program

    $cargo test \
      --manifest-path dex/Cargo.toml --no-default-features --features program
  )
}


_ example_helloworld
_ tpl
_ serum_dex
