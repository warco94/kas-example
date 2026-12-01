#!/bin/bash
#
# Bitbake environment.

set -eo pipefail

cd "$(dirname "$0")/.."

# Print colored messages
color_green="\e[01;32m"
color_yellow="\e[01;33m"
color_none="\e[00m"

# Make sure we activated the virtual env, and if not, do it before continuing
function ensure-venv() {
    if [[ -z "${VIRTUAL_ENV_PROMPT+x}" ]]; then
        . .venv/bin/activate
    fi
}

function log-info() {
    printf "\n${color_green}${*}${color_none}\n\n"
}

function log-warn() {
    printf "\n${color_yellow}${*}${color_none}\n\n"
}


IMAGE_CFG="kas/core-image-develer.yml"
export KAS_IMAGE_VERSION="3.3"

# Initialize the virtual env for building with kas
if [ ! -d .venv ]; then
    log-info "Create virtual env for kas"
    python3 -m venv .venv
    . .venv/bin/activate
    log-info "Install kas"
    pip install kas
fi

ensure-venv

NPROC=$(nproc)
# export BB_NUMBER_THREADS="$NPROC"
# export PARALLEL_MAKE="-j $((NPROC/2))"
