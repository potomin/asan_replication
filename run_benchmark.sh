#!/usr/bin/env bash
# Author: 蔡湘敏
# Student ID: 1240007751
# Purpose: Benchmark script entry point.
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
exec bash "$SCRIPT_DIR/scripts/run_benchmark.sh" "$@"
