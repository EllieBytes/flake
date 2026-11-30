#!/usr/bin/env bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
FLAKE_DIR="$SCRIPT_DIR/../.."

nix build --impure "path://$FLAKE_DIR#nixosConfigurations.penske.config.system.build.sdImage"
