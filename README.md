# compoundcents

Exact compound interest in cents

Compounds a principal in cents at a rate in basis points per period for N periods. Interest is floored to the cent each period, as a bank ledger does, so there is no floating-point drift.

Based on: Finance, Lucian Academy (company accounts)

## Usage

```prolog
?- consult('compoundcents.pl').

?- run(grow(0,500,10), Out).
Out = 0.

?- run(grow(10000,0,5), Out).
Out = 10000.

?- run(grow(10000,1000,1), Out).
Out = 11000.

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `compoundcents.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
