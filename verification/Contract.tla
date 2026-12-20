---- MODULE Contract ----
\* sync: 91f323f5610ac16c3db6b01dbb46ff270e4ee9d3
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@91f323f
\* anchor accepted: verification/model.k:5@91f323f
\* anchor post: verification/model.k:5@91f323f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,5,7}
Observed == {3,5,7}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@91f323f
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
