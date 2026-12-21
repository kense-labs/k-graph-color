---- MODULE Contract ----
\* sync: a7c9cbd74a50eee2e6a5dba3badee3e31c8b8332
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@a7c9cbd
\* anchor accepted: verification/model.k:5@a7c9cbd
\* anchor post: verification/model.k:5@a7c9cbd
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,9,10,13,14,15}
Observed == {5,9,10,13,14,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@a7c9cbd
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
