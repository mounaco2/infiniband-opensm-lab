#!/bin/bash
# Usage: ./ibsim-env.sh <command> [args]
export SIM_HOST="${SIM_HOST:-H1}"
export IBSIM_SERVER_PORT="${IBSIM_SERVER_PORT:-12345}"
export IBSIM_SERVER_NAME="${IBSIM_SERVER_NAME:-localhost}"
export LD_PRELOAD=/usr/lib/x86_64-linux-gnu/umad2sim/libumad2sim.so
exec "$@"
