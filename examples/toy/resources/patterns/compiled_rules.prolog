initiatedAt(rich(_3940)=true, _3956, _3910, _3962) :-
     happensAtIE(win_lottery(_3940),_3910),
     _3956=<_3910,
     _3910<_3962.

initiatedAt(location(_3940)=_3916, _3958, _3910, _3964) :-
     happensAtIE(go_to(_3940,_3916),_3910),
     _3958=<_3910,
     _3910<_3964.

terminatedAt(rich(_3940)=true, _3956, _3910, _3962) :-
     happensAtIE(lose_wallet(_3940),_3910),
     _3956=<_3910,
     _3910<_3962.

holdsForSDFluent(happy(_3940)=true,_3910) :-
     holdsForProcessedSimpleFluent(_3940,rich(_3940)=true,_3956),
     holdsForProcessedSimpleFluent(_3940,location(_3940)=pub,_3972),
     union_all([_3956,_3972],_3910).

ft(rich(_3934)=true,10):-
     grounding(rich(_3934)=true).

grounding(go_to(_4242,_4244)) :- 
     person(_4242),place(_4244).

grounding(lose_wallet(_4242)) :- 
     person(_4242).

grounding(win_lottery(_4242)) :- 
     person(_4242).

grounding(location(_4248)=pub) :- 
     person(_4248).

grounding(location(_4248)=home) :- 
     person(_4248).

grounding(location(_4248)=work) :- 
     person(_4248).

grounding(rich(_4248)=true) :- 
     person(_4248).

grounding(happy(_4248)=true) :- 
     person(_4248).

ft(rich(_4250)=true,10).

inputEntity(win_lottery(_3964)).
inputEntity(go_to(_3964,_3966)).
inputEntity(lose_wallet(_3964)).

outputEntity(rich(_4044)=true).
outputEntity(location(_4044)=pub).
outputEntity(location(_4044)=home).
outputEntity(location(_4044)=work).
outputEntity(happy(_4044)=true).

event(win_lottery(_4124)).
event(go_to(_4124,_4126)).
event(lose_wallet(_4124)).

simpleFluent(rich(_4204)=true).
simpleFluent(location(_4204)=pub).
simpleFluent(location(_4204)=home).
simpleFluent(location(_4204)=work).


sDFluent(happy(_4340)=true).

index(go_to(_4400,_4348),_4348).
index(win_lottery(_4348),_4348).
index(lose_wallet(_4348),_4348).
index(rich(_4348)=true,_4348).
index(location(_4348)=pub,_4348).
index(location(_4348)=home,_4348).
index(location(_4348)=work,_4348).
index(happy(_4348)=true,_4348).


cachingOrder2(_4684, rich(_4684)=true) :- % level in dependency graph: 1, processing order in component: 1
     person(_4684).

cachingOrder2(_4630, location(_4630)=work) :- % level in dependency graph: 1, processing order in component: 1
     person(_4630).

cachingOrder2(_4646, location(_4646)=home) :- % level in dependency graph: 1, processing order in component: 2
     person(_4646).

cachingOrder2(_4662, location(_4662)=pub) :- % level in dependency graph: 1, processing order in component: 3
     person(_4662).

cachingOrder2(_5034, happy(_5034)=true) :- % level in dependency graph: 2, processing order in component: 1
     person(_5034).

