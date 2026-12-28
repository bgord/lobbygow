#!/usr/bin/env bash

source bgord-scripts/base.sh
setup_base_config

OUTPUT_DIRECTORY="output"

info "Environment: production"
export NODE_ENV="production"

check_if_directory_exists node_modules

step_start "Build cache clean"
rm -rf $OUTPUT_DIRECTORY
step_end "Build cache clean"

step_start "Build directory create"
mkdir -p $OUTPUT_DIRECTORY
step_end "Build directory create"

step_start "Packages install"
bun install --production --no-save --exact
step_end "Packages install"

step_start "Infra directory create"
mkdir -p "$OUTPUT_DIRECTORY/infra"
step_end "Infra directory create"

step_start "App compile"
bun compile ./index.ts --no-compile-function-source --outfile "$OUTPUT_DIRECTORY/server"
step_end "App compile"
