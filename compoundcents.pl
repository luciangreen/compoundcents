%% compoundcents - Exact compound interest in cents
%% Based on: Finance, Lucian Academy (company accounts)
%% Author: Lucian Green, with Claude (Opus 5.5)

run(grow(Cents, Bp, N), Final) :- grow(N, Bp, Cents, Final).

grow(0, _, B, B) :- !.
grow(N, Bp, B0, B) :- B1 is B0 + B0 * Bp // 10000, N1 is N - 1, grow(N1, Bp, B1, B).
