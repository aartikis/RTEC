


/**************************************************************
 *                                                            *
 * An argumentation protocol in the language of RTEC          *
 *                                                            *
 * Original formalisation in C+:                              *
 * Artikis et al, Artificial Intelligence, 2007               *
 *								                              *
 **************************************************************/

/**************************************************************
 * ACTIONS
 *
 * claim(ProtagonistRole, Q)
 * concede(ProtagonistRole, Q)
 * retract(ProtagonistRole, Q)
 * deny(ProtagonistRole, Q)
 * object(Action, ProtagonistRole, Q)
 * declare_determiner(Role)
 **************************************************************/

/**************************************************************

 * Departures from original formalisation in C+:
 Most fluents are role-specific, as opposed to agent-specific
 This is allows for the possibility that many agents
 occupy the role of proponent/opponent.

 Action points
 -replace statically determined fluents by simple ones to compile
 -how does 'initially' propagate through the hierarchy?
 -is 'ft' implemented? What is the syntax?
 -groundings
 -define all deadline facts
 -everything related to declarations (I stopped at permissions)
 -distnguish between 'timely' and 'turn'; 'initialState'
 -optmisations

****************************************************************/


%%%%%%%%%%%%%% Premises

initially(premise(_ProtagonistRole,_Q)=f).

%%% claiming a proposition

% effects on the premises of the role of the agent that made the claim

initiatedAt(premise(ProtagonistRole,Q)=t, T) :-
    happensAt(claim(Ag,Q), T),
    roleOf(Ag,ProtagonistRole),
    holdsAt(premise(ProtagonistRole,Q)=f, T),
    \+ holdsAt(objectionable(ProtagonistRole,claim,Q)=true, T).

initiatedAt(premise(ProtagonistRole,Q)=self_claim_attempt, T) :-
    happensAt(claim(Ag,Q), T),
    roleOf(Ag,ProtagonistRole),
    holdsAt(premise(ProtagonistRole,Q)=f, T),
    holdsAt(objectionable(ProtagonistRole,claim,Q)=true, T).

fi(premise(ProtagonistRole,Q)=self_claim_attempt, premise(ProtagonistRole,Q)=t, D):-
    objectionDeadline(D).

initiatedAt(premise(ProtagonistRole,Q)=f, T) :-
    happensAt(object(claim,ProtagonistRole,Q), T),
    holdsAt(premise(ProtagonistRole,Q)=self_claim_attempt, T).

% effects on the premises of the other protagonist role

initiatedAt(premise(ProtagonistRole2,Q)=u, T) :-
    happensAt(claim(Ag, Q), T),
    roleOf(Ag,ProtagonistRole),
    \+ ProtagonistRole=ProtagonistRole2,
    holdsAt(premise(ProtagonistRole,Q)=f, T),
    holdsAt(premise(ProtagonistRole2,Q)=f, T),
    \+ holdsAt(objectionable(ProtagonistRole,claim,Q)=true, T).

initiatedAt(premise(ProtagonistRole2,Q)=other_claim_attempt, T) :-
    happensAt(claim(Ag,Q), T),
    roleOf(Ag,ProtagonistRole),
    \+ ProtagonistRole=ProtagonistRole2,
    holdsAt(premise(ProtagonistRole,Q)=f, T),
    holdsAt(premise(ProtagonistRole2,Q)=f, T),
    holdsAt(objectionable(ProtagonistRole,claim,Q)=true, T).

fi(premise(ProtagonistRole2,Q)=other_claim_attempt, premise(ProtagonistRole2,Q)=u, D):-
    objectionDeadline(D).

initiatedAt(premise(ProtagonistRole2,Q)=f, T) :-
    happensAt(object(claim,ProtagonistRole,Q), T),
    \+ ProtagonistRole=ProtagonistRole2,
    holdsAt(premise(ProtagonistRole2,Q)=other_claim_attempt, T).

%%% conceding to a proposition

initiatedAt(premise(ProtagonistRole,Q)=t, T) :-
    happensAt(concede(Ag,Q), T),
    roleOf(Ag,ProtagonistRole),
    holdsAt(premise(ProtagonistRole,Q)=u, T),
    \+ holdsAt(objectionable(ProtagonistRole,concede,Q)=true, T).

initiatedAt(premise(ProtagonistRole,Q)=concession_attempt, T) :-
    happensAt(concede(Ag,Q), T),
    roleOf(Ag,ProtagonistRole),
    holdsAt(premise(ProtagonistRole,Q)=u, T),
    holdsAt(objectionable(ProtagonistRole,concede,Q)=true, T).

fi(premise(ProtagonistRole,Q)=concession_attempt, premise(ProtagonistRole,Q)=t, D):-
    objectionDeadline(D).

initiatedAt(premise(ProtagonistRole,Q)=u, T) :-
    happensAt(object(concede,ProtagonistRole,Q), T),
    holdsAt(premise(ProtagonistRole,Q)=concession_attempt, T).

%%% retracting a proposition

% effects on the premises of the role of the agent that made the retraction

initiatedAt(premise(ProtagonistRole,Q)=f, T) :-
    happensAt(retract(Ag,Q), T),
    roleOf(Ag,ProtagonistRole),
    holdsAt(premise(ProtagonistRole,Q)=t, T),
    \+ holdsAt(objectionable(ProtagonistRole,retract,Q)=true, T).

initiatedAt(premise(ProtagonistRole,Q)=self_retraction_attempt, T) :-
    happensAt(retract(Ag,Q), T),
    roleOf(Ag,ProtagonistRole),
    holdsAt(premise(ProtagonistRole,Q)=t, T),
    holdsAt(objectionable(ProtagonistRole,retract,Q)=true, T).

fi(premise(ProtagonistRole,Q)=self_retraction_attempt, premise(ProtagonistRole,Q)=f, D):-
    objectionDeadline(D).

initiatedAt(premise(ProtagonistRole,Q)=t, T) :-
    happensAt(object(retract,ProtagonistRole,Q), T),
    holdsAt(premise(ProtagonistRole,Q)=self_retraction_attempt, T).

% effects on the premises of the other protagonist role

initiatedAt(premise(ProtagonistRole2,Q)=f, T) :-
    happensAt(retract(Ag,Q), T),
    roleOf(Ag,ProtagonistRole),
    \+ ProtagonistRole=ProtagonistRole2,
    holdsAt(premise(ProtagonistRole,Q)=t, T),
    holdsAt(premise(ProtagonistRole2,Q)=u, T),
    \+ holdsAt(objectionable(ProtagonistRole,retract,Q)=true, T).

initiatedAt(premise(ProtagonistRole2,Q)=other_retraction_attempt, T) :-
    happensAt(retract(Ag,Q), T),
    roleOf(Ag,ProtagonistRole),
    \+ ProtagonistRole=ProtagonistRole2,
    holdsAt(premise(ProtagonistRole,Q)=t, T),
    holdsAt(premise(ProtagonistRole2,Q)=u, T),
    holdsAt(objectionable(ProtagonistRole,retract,Q)=true, T).

fi(premise(ProtagonistRole2,Q)=other_retraction_attempt, premise(ProtagonistRole2,Q)=f, D):-
    objectionDeadline(D).

initiatedAt(premise(ProtagonistRole2,Q)=u, T) :-
    happensAt(object(retract,ProtagonistRole,Q), T),
    \+ ProtagonistRole=ProtagonistRole2,
    holdsAt(premise(ProtagonistRole2,Q)=other_retraction_attempt, T).

%%% denying a proposition

initiatedAt(premise(ProtagonistRole,Q)=f, T) :-
    happensAt(deny(Ag,Q), T),
    roleOf(Ag,ProtagonistRole),
    holdsAt(premise(ProtagonistRole,Q)=u, T),
    \+ holdsAt(objectionable(ProtagonistRole,deny,Q)=true, T).

initiatedAt(premise(ProtagonistRole,Q)=denial_attempt, T) :-
    happensAt(deny(Ag,Q), T),
    roleOf(Ag,ProtagonistRole),
    holdsAt(premise(ProtagonistRole,Q)=u, T),
    holdsAt(objectionable(ProtagonistRole,deny,Q)=true, T).

fi(premise(ProtagonistRole,Q)=denial_attempt, premise(ProtagonistRole,Q)=f, D):-
    objectionDeadline(D).

initiatedAt(premise(ProtagonistRole,Q)=u, T) :-
    happensAt(object(deny,ProtagonistRole,Q), T),
    holdsAt(premise(ProtagonistRole,Q)=denial_attempt,T).

%%%%%%%%%%%%%% Proper Actions

/*

%%% Statically determined fluent representation

holdsFor(proper(ProtagonistRole,claim,Q)=true, I) :-
    holdsFor(premise(ProtagonistRole,Q)=f, I).

holdsFor(proper(ProtagonistRole,concede,Q)=true, I) :-
    holdsFor(premise(ProtagonistRole,Q)=u, I).

holdsFor(proper(ProtagonistRole,retract,Q)=true, I) :-
    holdsFor(premise(ProtagonistRole,Q)=t, I).

holdsFor(proper(ProtagonistRole,deny,Q)=true, I) :-
    holdsFor(premise(ProtagonistRole,Q)=u, I).

*/

%%% Simple fluent representation

initiatedAt(proper(ProtagonistRole,claim,Q)=true, T) :-
    initiatedAt(premise(ProtagonistRole,Q)=f, T).
terminatedAt(proper(ProtagonistRole,claim,Q)=true, T) :-
    initiatedAt(premise(ProtagonistRole,Q)=V, T), \+ V=f.

initiatedAt(proper(ProtagonistRole,concede,Q)=true, T) :-
    initiatedAt(premise(ProtagonistRole,Q)=u, T).
terminatedAt(proper(ProtagonistRole,concede,Q)=true, T) :-
    initiatedAt(premise(ProtagonistRole,Q)=V, T), \+ V=u.

initiatedAt(proper(ProtagonistRole,retract,Q)=true, T) :-
    initiatedAt(premise(ProtagonistRole,Q)=t, T).
terminatedAt(proper(ProtagonistRole,retract,Q)=true, T) :-
    initiatedAt(premise(ProtagonistRole,Q)=V, T), \+ V=t.

initiatedAt(proper(ProtagonistRole,deny,Q)=true, T) :-
    initiatedAt(premise(ProtagonistRole,Q)=u, T).
terminatedAt(proper(ProtagonistRole,deny,Q)=true, T) :-
    initiatedAt(premise(ProtagonistRole,Q)=V, T), \+ V=u.

%%%%%%%%%%%%%% Timely Actions

initially(potentially_timely=proponent).

fi(potentially_timely=proponent, potentially_timely=opponent, D):-
    roundTimespan(D).

fi(potentially_timely=opponent, potentially_timely=proponent, D):-
    roundTimespan(D).

/*
%%% Statically determined fluent representation

holdsFor(timely=ProtagonistRole, I) :-
    holdsFor(potentially_timely=ProtagonistRole, I1),
    holdsFor(timely_determiner=true, I2),
    relative_complement_all(I1, [I2], I).
*/

%%% Simple fluent representation

initiatedAt(timely=ProtagonistRole, T) :-
    initiatedAt(potentially_timely=ProtagonistRole, T),
    \+ holdsAt(timely_determiner=true, T).

terminatedAt(timely=ProtagonistRole, T) :-
    initiatedAt(potentially_timely=ProtagonistRole2, T),
    \+ ProtagonistRole=ProtagonistRole2.

terminatedAt(timely=_ProtagonistRole, T) :-
    initiatedAt(timely_determiner=true, T).

%%%%%%%%%%%%%% Objectionable Actions

/*

%%% Statically determined fluent representation

holdsFor(objectionable(ProtagonistRole,claim,Q)=true, I) :-
    holdsFor(proper(ProtagonistRole,claim,Q)=true, I1),
    holdsFor(timely=ProtagonistRole, I2),
    relative_complement_all(I1, [I2], I).

holdsFor(objectionable(ProtagonistRole,concede,Q)=true, I) :-
    holdsFor(proper(ProtagonistRole,concede,Q)=true, I1),
    holdsFor(timely=ProtagonistRole, I2),
    relative_complement_all(I1, [I2], I).

holdsFor(objectionable(ProtagonistRole,retract,Q)=true, I) :-
    holdsFor(proper(ProtagonistRole,retract,Q)=true, I1),
    holdsFor(timely=ProtagonistRole, I2),
    relative_complement_all(I1, [I2], I).

holdsFor(objectionable(ProtagonistRole,deny,Q)=true, I) :-
    holdsFor(proper(ProtagonistRole,deny,Q)=true, I1),
    holdsFor(timely=ProtagonistRole, I2),
    relative_complement_all(I1, [I2], I).

*/

%%% Simple fluent representation

initiatedAt(objectionable(ProtagonistRole,claim,Q)=true, T) :-
    initiatedAt(proper(ProtagonistRole,claim,Q)=true, T),
    \+ initiatedAt(timely=ProtagonistRole, T),
    \+ holdsAt(timely=ProtagonistRole, T).
terminatedAt(objectionable(ProtagonistRole,claim,Q)=true, T) :-
    terminatedAt(proper(ProtagonistRole,claim,Q)=true, T).
terminatedAt(objectionable(ProtagonistRole,claim,_Q)=true, T) :-
    terminatedAt(timely=ProtagonistRole, T).

initiatedAt(objectionable(ProtagonistRole,concede,Q)=true, T) :-
    initiatedAt(proper(ProtagonistRole,concede,Q)=true, T),
    \+ holdsAt(timely=ProtagonistRole, T).
terminatedAt(objectionable(ProtagonistRole,concede,Q)=true, T) :-
    terminatedAt(proper(ProtagonistRole,concede,Q)=true, T).
terminatedAt(objectionable(ProtagonistRole,concede,_Q)=true, T) :-
    terminatedAt(timely=ProtagonistRole, T).

initiatedAt(objectionable(ProtagonistRole,retract,Q)=true, T) :-
    initiatedAt(proper(ProtagonistRole,retract,Q)=true, T),
    \+ holdsAt(timely=ProtagonistRole, T).
terminatedAt(objectionable(ProtagonistRole,retract,Q)=true, T) :-
    terminatedAt(proper(ProtagonistRole,retract,Q)=true, T).
terminatedAt(objectionable(ProtagonistRole,retract,_Q)=true, T) :-
    terminatedAt(timely=ProtagonistRole, T).

initiatedAt(objectionable(ProtagonistRole,deny,Q)=true, T) :-
    initiatedAt(proper(ProtagonistRole,deny,Q)=true, T),
    \+ holdsAt(timely=ProtagonistRole, T).
terminatedAt(objectionable(ProtagonistRole,deny,Q)=true, T) :-
    terminatedAt(proper(ProtagonistRole,deny,Q)=true, T).
terminatedAt(objectionable(ProtagonistRole,deny,_Q)=true, T) :-
    terminatedAt(timely=ProtagonistRole, T).

%%%%%%%%%%%%%% Recording objectionable Actions

initially(objActions(_ProtagonistRole)=false).

initiatedAt(objActions(ProtagonistRole)=true, T) :-
    happensAt(claim(Ag,Q), T),
    roleOf(Ag,ProtagonistRole),
    holdsAt(objectionable(ProtagonistRole,claim,Q)=true, T).

initiatedAt(objActions(ProtagonistRole)=true, T) :-
    happensAt(concede(Ag,Q), T),
    roleOf(Ag,ProtagonistRole),
    holdsAt(objectionable(ProtagonistRole,concede,Q)=true, T).

initiatedAt(objActions(ProtagonistRole)=true, T) :-
    happensAt(retract(Ag,Q), T),
    roleOf(Ag,ProtagonistRole),
    holdsAt(objectionable(ProtagonistRole,retract,Q)=true, T).

initiatedAt(objActions(ProtagonistRole)=true, T) :-
    happensAt(deny(Ag,Q), T),
    roleOf(Ag,ProtagonistRole),
    holdsAt(objectionable(ProtagonistRole,deny,Q)=true, T).

fi(objActions(ProtagonistRole)=true, objActions(ProtagonistRole)=false, D):-
    redFlagPeriod(D).

p(objActions(_ProtagonistRole)=true).

%%%%%%%%%%%%%% Permitted Actions

holdsFor(per(ProtagonistRole,claim,Q)=true, I) :-
    holdsFor(objectionable(ProtagonistRole,claim,Q)=true, I1),
    complement_all([I1], I2),
    holdsFor(objActions(ProtagonistRole)=false, I3),
    union_all([I2,I3], I).

holdsFor(per(ProtagonistRole,concede,Q)=true, I) :-
    holdsFor(objectionable(ProtagonistRole,concede,Q)=true, I1),
    complement_all([I1], I2),
    holdsFor(objActions(ProtagonistRole)=false, I3),
    union_all([I2,I3], I).

holdsFor(per(ProtagonistRole,retract,Q)=true, I) :-
    holdsFor(objectionable(ProtagonistRole,retract,Q)=true, I1),
    complement_all([I1], I2),
    holdsFor(objActions(ProtagonistRole)=false, I3),
    union_all([I2,I3], I).

holdsFor(per(ProtagonistRole,deny,Q)=true, I) :-
    holdsFor(objectionable(ProtagonistRole,deny,Q)=true, I1),
    complement_all([I1], I2),
    holdsFor(objActions(ProtagonistRole)=false, I3),
    union_all([I2,I3], I).

%%%%%%%%%%%%%% Enforcement strategies

initiatedAt(sanctioned(Ag)=true, T) :-
    happensAt(claim(Ag,Q), T),
    roleOf(Ag,ProtagonistRole),
    \+ holdsAt(per(ProtagonistRole,claim,Q)=true, T).

initiatedAt(sanctioned(Ag)=true, T) :-
    happensAt(concede(Ag,Q), T),
    roleOf(Ag,ProtagonistRole),
    \+ holdsAt(per(ProtagonistRole,concede,Q)=true, T).

initiatedAt(sanctioned(Ag)=true, T) :-
    happensAt(retract(Ag,Q), T),
    roleOf(Ag,ProtagonistRole),
    \+ holdsAt(per(ProtagonistRole,retract,Q)=true, T).

initiatedAt(sanctioned(Ag)=true, T) :-
    happensAt(deny(Ag,Q), T),
    roleOf(Ag,ProtagonistRole),
    \+ holdsAt(per(ProtagonistRole,deny,Q)=true, T).

ft(sanctioned(_Ag)=true, D):-
    sanctionPeriod(D).

%%%%%%%%%%%%%% Declaring the winner

%%% Winning
%%% this is a vanilla implementation of 'winning', sufficient for scalability experiments
%%% an actual logic of disputation is necessary in order to test with real agents-eg LLMs

initially(winning=none).

fi(winning=none, winning=opponent, D)       :- flip(D).
fi(winning=proponent, winning=opponent, D)  :- flip(D).
fi(winning=opponent, winning=proponent, D)  :- flip(D).

%holdsFor(winning=proponent, I) :-
%    holdsFor(acceptedTopic=true, I).

%holdsFor(winning=opponent, I) :-
%    holdsFor(acceptsTopic(proponent)=false, I).

% The rule below is an illustration of the benefits of 'default' rules of action language C+
% ie it is not posssible to express 'default' rules in the Event Calculus

%holdsFor(winning=none, I) :-
%    holdsFor(acceptsTopic(proponent)=true, I1),
%    holdsFor(acceptsTopic(opponent)=false, I2),
%    intersect_all([I1,I2], I).

%%% Winner

initiatedAt(winner=ProtagonistRole, T) :-
    happensAt(declare(_Ag, ProtagonistRole), T),
    \+ holdsAt(objectionable_declare(ProtagonistRole)=true, T).

initiatedAt(winner=declaration_attempt_proponent, T) :-
    happensAt(declare(_Ag, proponent), T),
    holdsAt(objectionable_declare(proponent)=true, T).

initiatedAt(winner=declaration_attempt_opponent, T) :-
    happensAt(declare(_Ag, opponent), T),
    holdsAt(objectionable_declare(opponent)=true, T).

fi(winner=declaration_attempt_proponent, winner=proponent, D):-
    objectionDeadline(D).

fi(winner=declaration_attempt_opponent, winner=opponent, D):-
    objectionDeadline(D).

initiatedAt(winner=none, T) :-
    happensAt(object_declare, T),
    holdsAt(winner=declaration_attempt_proponent, T).

initiatedAt(winner=none, T) :-
    happensAt(object_declare, T),
    holdsAt(winner=declaration_attempt_opponent, T).

%%% Winner
%%% alternative formulation where effects are directly applied,
%%% but may be retraced later by an objection
/*
initiatedAt(winner=ProtagonistRole, T) :-
    happensAt(declare(_Ag, ProtagonistRole), T),

initiatedAt(aux_winner=true, T) :-
    happensAt(declare(_Ag, ProtagonistRole), T),
    holdsAt(objectionable_declare(ProtagonistRole)=true, T).

ft(aux_winner=true, D):-
    someDeadline(D).

initiatedAt(winner=none, T) :-
    happensAt(object_declare, T),
    holdsAt(aux_winner=true, T).
*/

%%% Proper

holdsFor(proper_declare(ProtagonistRole)=true, I) :-
    holdsFor(winning=ProtagonistRole, I1),
    holdsFor(winning=none, I2),
    union_all([I1,I2], I3),
    holdsFor(winner=ProtagonistRole, I4),
    relative_complement_all(I3, [I4], I).

%%% Timely

initially(timely_determiner=false).

fi(timely_determiner=false, timely_determiner=true, D):-
    roundsNo(RN), roundTimespan(RTS), D is RTS*2*RN.

%%% Objectionable

holdsFor(objectionable_declare(ProtagonistRole)=true, I) :-
    holdsFor(proper_declare(ProtagonistRole)=true, I1),
    holdsFor(timely_determiner=true, I2),
    intersect_all([I1,I2], I3),
    complement_all([I3], I4),
    holdsFor(winner=ProtagonistRole, I5),
    complement_all([I5], I6),
    intersect_all([I4,I6], I).

%%% Obligations

holdsFor(obl_declare(ProtagonistRole)=true, I) :-
    holdsFor(timely_determiner=true, I1),
    holdsFor(winning=ProtagonistRole, I2),
    holdsFor(winner=ProtagonistRole, I3),
    complement_all([I3], I4),
    intersect_all([I1,I2,I4], I).

%%% Sanctions

initiatedAt(sanctioned_determiner=true, T) :-
    happensAt(declare(determiner, ProtagonistRole), T),
    holdsAt(per_declare(ProtagonistRole)=true, T).


%%%%%%%%%%%%%% facts for grounding

%%% the facts below depend on the dialogue under consideration

dynamicDomain(agent(_)).
dynamicDomain(proposition(_)).

%%%%%%%%%%%%%%%%% Grounding

%%% actions of protagonists

grounding(claim(Ag,Q)):-
    agent(Ag),
    roleOf(Ag,ProtagonistRole), protagonistRole(ProtagonistRole),
    proposition(Q).

grounding(concede(Ag,Q)):-
    agent(Ag), 
    roleOf(Ag,ProtagonistRole), protagonistRole(ProtagonistRole),
    proposition(Q).

grounding(retract(Ag,Q)):-
    agent(Ag), 
    roleOf(Ag,ProtagonistRole), protagonistRole(ProtagonistRole),
    proposition(Q).

grounding(deny(Ag,Q)):-
    agent(Ag),
    roleOf(Ag,ProtagonistRole), protagonistRole(ProtagonistRole),
    proposition(Q).

%%% objections to the actions of protagonists

grounding(object(Ac,ProtagonistRole,Q)):-
    action(Ac), protagonistRole(ProtagonistRole), proposition(Q).

%%% premises

grounding(premise(ProtagonistRole,Q)=t):-
    protagonistRole(ProtagonistRole), proposition(Q).
grounding(premise(ProtagonistRole,Q)=u):-
    protagonistRole(ProtagonistRole), proposition(Q).
grounding(premise(ProtagonistRole,Q)=f):-
    protagonistRole(ProtagonistRole), proposition(Q).

grounding(premise(ProtagonistRole,Q)=self_claim_attempt):-
    protagonistRole(ProtagonistRole), proposition(Q).
grounding(premise(ProtagonistRole,Q)=other_claim_attempt):-
    protagonistRole(ProtagonistRole), proposition(Q).

grounding(premise(ProtagonistRole,Q)=concession_attempt):-
    protagonistRole(ProtagonistRole), proposition(Q).

grounding(premise(ProtagonistRole,Q)=self_retraction_attempt):-
    protagonistRole(ProtagonistRole), proposition(Q).
grounding(premise(ProtagonistRole,Q)=other_retraction_attempt):-
    protagonistRole(ProtagonistRole), proposition(Q).

grounding(premise(ProtagonistRole,Q)=denial_attempt):-
    protagonistRole(ProtagonistRole), proposition(Q).

%%% proper actions

grounding(proper(ProtagonistRole,Ac,Q)=true):-
    protagonistRole(ProtagonistRole), action(Ac), proposition(Q).

%%% timely actions

grounding(potentially_timely=ProtagonistRole):-
    protagonistRole(ProtagonistRole).

grounding(timely=ProtagonistRole):-
    protagonistRole(ProtagonistRole).

%%% objectionable actions

grounding(objectionable(ProtagonistRole,Ac,Q)=true):-
    protagonistRole(ProtagonistRole), action(Ac), proposition(Q).

grounding(objActions(ProtagonistRole)=true) :-
    protagonistRole(ProtagonistRole).

grounding(objActions(ProtagonistRole)=false) :-
    protagonistRole(ProtagonistRole).

%% permitted actions

grounding(per(ProtagonistRole,Ac,Q)=true) :-
    protagonistRole(ProtagonistRole), action(Ac), proposition(Q).

%%% sanctions

grounding(sanctioned(Ag)=true) :-
    agent(Ag).

%%% declarations

grounding(declare(Ag, ProtagonistRole)) :-
    agent(Ag), roleOf(Ag,determiner), protagonistRole(ProtagonistRole).

%%% winning

grounding(winning=none).
grounding(winning=ProtagonistRole) :-
    protagonistRole(ProtagonistRole).

%%% winner

grounding(winner=none).
grounding(winner=ProtagonistRole) :-
    protagonistRole(ProtagonistRole).
grounding(winner=declaration_attempt_proponent). %:-
grounding(winner=declaration_attempt_opponent). %:-

%%% proper

grounding(proper_declare(ProtagonistRole)=true) :-
    protagonistRole(ProtagonistRole).

%%% timely

% the facts below do not have variables; is it necessary to define 'grounding'?
% Yes, there are needed in order for the compiler to generate their cachingOrder2 rules.
grounding(timely_determiner=true).
grounding(timely_determiner=false).

%%% objectionable

grounding(objectionable_declare(ProtagonistRole)=true) :-
    protagonistRole(ProtagonistRole).

%%% permission

grounding(per_declare(ProtagonistRole)=true) :-
    protagonistRole(ProtagonistRole).

%%% obligation

grounding(obl_declare(ProtagonistRole)=true) :-
    protagonistRole(ProtagonistRole).

%%% sanctions

grounding(sanctioned_determiner=true).


