---- MODULE Contract ----
\* sync: 79c1edd93d09ae74a63ca5e05d5c692371d6f347
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@79c1edd
\* anchor accepted: verification/model.k:5@79c1edd
\* anchor post: verification/model.k:5@79c1edd
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,9,10,13,14,15}
Observed == {5,9,10,13,14,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@79c1edd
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
