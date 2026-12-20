---- MODULE Contract ----
\* sync: d064c0e160fd55076d6504ecf1141921e04135fa
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@d064c0e
\* anchor accepted: verification/model.k:5@d064c0e
\* anchor post: verification/model.k:5@d064c0e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,5,7}
Observed == {3,5,7}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@d064c0e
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
