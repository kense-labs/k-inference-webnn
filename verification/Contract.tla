---- MODULE Contract ----
\* sync: 84c13eb0677bb78a5499691d604d7627b5e4bd68
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@84c13eb
\* anchor accepted: verification/model.k:6@84c13eb
\* anchor post: verification/model.k:6@84c13eb
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4,5,6,7,8}
Observed == {2,4,5,6,7,8}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@84c13eb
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
