#!/usr/bin/env bash
#
# Downloads and runs the latest stake-o-matic binary
#

solana_version=edge
curl -sSf https://raw.githubusercontent.com/trezoa-team/trezoa/v1.0.0/install/trezoa-install-init.sh \
    | sh -s - $solana_version \
        --no-modify-path \
        --data-dir ./trezoa-install \
        --config ./trezoa-install/config.yml

export PATH="$PWD/trezoa-install/releases/$solana_version/trezoa-release/bin/:$PATH"

set -x
exec trezoa-stake-o-matic "$@"
