# Independent Reproduction Report

Prepared by: 蔡湘敏
Student ID: 1240007751
Date: 29 November 2026

## 1. Objective

This independent reproduction was conducted to verify that the
group's ASan benchmark workflow could be executed successfully
in a separate experimental run.

The results are reported separately from Member 3's primary
formal experiment.

## 2. Experimental Environment

- OS: Ubuntu 24.04.5 LTS
- Environment: WSL2
- Kernel: Linux 6.18.58.1
- Architecture: x86_64
- CPU: AMD Ryzen 7 8845H
- Memory: approximately 15 GiB
- Compiler: Ubuntu Clang 18.1.3
- LLVM test-suite commit:
  d3f64b96fe6176716771a2e172f799caf1239b5b

See `environment.txt` for the detailed environment record.

## 3. Experimental Method

Three LLVM Shootout benchmarks were tested:

- ary3 (input: 1,500,000)
- heapsort (input: 8,000,000)
- matrix (input: 3,000,000)

Each benchmark was compiled in two configurations:

- Baseline: Clang -O2
- ASan: Clang -O2 with AddressSanitizer enabled

The formal benchmark script was executed with five valid
paired measurements per benchmark.

The script also performed validated warm-up runs,
checked program outputs against reference outputs,
and collected runtime and supplementary memory metrics.

ASAN_OPTIONS was set to detect_leaks=0 during execution.

## 4. Results

| Benchmark | Baseline Mean (s) | ASan Mean (s) | Runtime Overhead |
|---|---:|---:|---:|
| ary3 | 0.3300 | 0.9840 | 200.51% |
| heapsort | 3.5140 | 4.2020 | 19.73% |
| matrix | 1.5120 | 4.3700 | 189.37% |

All three benchmarks completed five valid paired measurements.

All 72 CSV records passed the recorded validity checks.
Normal and ASan builds produced identical reference outputs.

## 5. Build Verification

All six baseline and ASan binaries were independently rebuilt
using the documented compilation commands.

Their SHA-256 hashes matched the corresponding existing binaries.

See `build_hashes.txt` for the recorded hashes.

## 6. Comparison and Limitations

This experiment is an independent reproduction, not a replacement
for Member 3's primary experiment.

Both experiments used the same benchmark inputs, configuration
labels, GNU time collector, and whole-process measurement scope.

However, their measured runtime overheads differed.

Possible environmental and runtime-related factors require
further investigation. The exact cause of the differences has
not been established.

The elapsed-time measurements use GNU time's %e output,
which has limited decimal precision.

These results should therefore be interpreted as measurements
from this particular WSL2 environment, rather than universal
performance figures.

## 7. Reproduction Artifacts

The accompanying directory contains:

- `environment.txt`: experimental environment information
- `build_hashes.txt`: SHA-256 hashes of six binaries
- `formal_runs.csv`: raw formal measurement records
- `formal_logs/`: original execution logs

These artifacts are retained separately from the group's
primary formal experiment.
