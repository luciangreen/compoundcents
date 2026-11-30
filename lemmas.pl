% Machine-checked lemmas for compoundcents: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(never_below_principal).
lemma_name(monotone_in_periods).
lemma_name(bounded_by_real_compounding).
lemma_name(zero_rate_identity).

lemma(never_below_principal, grow(C, _, _), F) :- F >= C.
lemma(monotone_in_periods, grow(C, Bp, N), F) :- ( N > 0 -> N1 is N - 1, run(grow(C, Bp, N1), F1), F1 =< F ; true ).
lemma(bounded_by_real_compounding, grow(C, Bp, N), F) :- F * 10000^N =< C * (10000 + Bp)^N.
lemma(zero_rate_identity, grow(C, Bp, _), F) :- ( Bp =:= 0 -> F =:= C ; true ).
