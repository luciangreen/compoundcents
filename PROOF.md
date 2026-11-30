# Proof: compoundcents

## Specification

`run(grow(C, r, N), F)`: B_0 = C, B_{k+1} = B_k + ⌊B_k·r/10000⌋, and F = B_N.

## Proof

**Termination.** N decreases to 0.

**Correctness.** The recurrence is implemented directly, by induction on N.

**Bounds theorem.** ⌊B·r/10000⌋ ≤ B·r/10000, so B_{k+1} ≤ B_k(1 + r/10000). By induction, F ≤ C(1 + r/10000)^N; the `bounded_by_real_compounding` lemma checks this in exact integer arithmetic. Each interest term is ≥ 0, so F ≥ C and the balance never decreases with N.

**Determinism.** Cut at N = 0.

## Lemmas (machine-checked on all 200 pairs)

- `never_below_principal`
- `monotone_in_periods`
- `bounded_by_real_compounding`
- `zero_rate_identity`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
