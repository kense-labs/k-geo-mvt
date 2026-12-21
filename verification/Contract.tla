---- MODULE Contract ----
\* sync: 17adc8a5fade6f1ffb5e82e6b7e990b2b938d69d
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@17adc8a
\* anchor accepted: verification/model.k:5@17adc8a
\* anchor post: verification/model.k:5@17adc8a
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8,9}
Observed == {7,8,9}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@17adc8a
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
