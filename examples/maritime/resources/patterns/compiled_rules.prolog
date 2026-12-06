:- dynamic vessel/1, vpair/2.

initiatedAt(trawlingMovement(_2390)=true, _2406, _2360, _2412) :-
     happensAtIE(change_in_heading(_2390),_2360),
     _2406=<_2360,
     _2360<_2412.

terminatedAt(trawlingMovement(_2390)=true, _2406, _2360, _2412) :-
     happensAtIE(gap_start(_2390),_2360),
     _2406=<_2360,
     _2360<_2412.

fi(trawlingMovement(_2394)=true,trawlingMovement(_2394)=false,600):-
     grounding(trawlingMovement(_2394)=true),
     grounding(trawlingMovement(_2394)=false).

collectIntervals2(_2364, proximity(_2364,_2366)=true) :-
     vpair(_2364,_2366).

needsGrounding(_2578,_2580,_2582) :- 
     fail.

grounding(change_in_speed_start(_2742)) :- 
     vessel(_2742).

grounding(change_in_speed_end(_2742)) :- 
     vessel(_2742).

grounding(change_in_heading(_2742)) :- 
     vessel(_2742).

grounding(stop_start(_2742)) :- 
     vessel(_2742).

grounding(stop_end(_2742)) :- 
     vessel(_2742).

grounding(slow_motion_start(_2742)) :- 
     vessel(_2742).

grounding(slow_motion_end(_2742)) :- 
     vessel(_2742).

grounding(gap_start(_2742)) :- 
     vessel(_2742).

grounding(gap_end(_2742)) :- 
     vessel(_2742).

grounding(entersArea(_2742,_2744)) :- 
     vessel(_2742),areaType(_2744).

grounding(leavesArea(_2742,_2744)) :- 
     vessel(_2742),areaType(_2744).

grounding(coord(_2742,_2744,_2746)) :- 
     vessel(_2742).

grounding(velocity(_2742,_2744,_2746,_2748)) :- 
     vessel(_2742).

grounding(proximity(_2748,_2750)=true) :- 
     vpair(_2748,_2750).

grounding(trawlingMovement(_2748)=true) :- 
     vessel(_2748),vesselType(_2748,fishing).

grounding(trawlingMovement(_2748)=false) :- 
     vessel(_2748),vesselType(_2748,fishing).

p(trawlingMovement(_2742)=true).

inputEntity(change_in_heading(_2414)).
inputEntity(gap_start(_2414)).
inputEntity(change_in_speed_start(_2414)).
inputEntity(change_in_speed_end(_2414)).
inputEntity(stop_start(_2414)).
inputEntity(stop_end(_2414)).
inputEntity(slow_motion_start(_2414)).
inputEntity(slow_motion_end(_2414)).
inputEntity(gap_end(_2414)).
inputEntity(entersArea(_2414,_2416)).
inputEntity(leavesArea(_2414,_2416)).
inputEntity(coord(_2414,_2416,_2418)).
inputEntity(velocity(_2414,_2416,_2418,_2420)).
inputEntity(proximity(_2420,_2422)=true).

outputEntity(trawlingMovement(_2560)=true).
outputEntity(trawlingMovement(_2560)=false).

event(change_in_heading(_2622)).
event(gap_start(_2622)).
event(change_in_speed_start(_2622)).
event(change_in_speed_end(_2622)).
event(stop_start(_2622)).
event(stop_end(_2622)).
event(slow_motion_start(_2622)).
event(slow_motion_end(_2622)).
event(gap_end(_2622)).
event(entersArea(_2622,_2624)).
event(leavesArea(_2622,_2624)).
event(coord(_2622,_2624,_2626)).
event(velocity(_2622,_2624,_2626,_2628)).

simpleFluent(trawlingMovement(_2762)=true).
simpleFluent(trawlingMovement(_2762)=false).


sDFluent(proximity(_2886,_2888)=true).

index(change_in_heading(_2894),_2894).
index(gap_start(_2894),_2894).
index(change_in_speed_start(_2894),_2894).
index(change_in_speed_end(_2894),_2894).
index(stop_start(_2894),_2894).
index(stop_end(_2894),_2894).
index(slow_motion_start(_2894),_2894).
index(slow_motion_end(_2894),_2894).
index(gap_end(_2894),_2894).
index(entersArea(_2894,_2948),_2894).
index(leavesArea(_2894,_2948),_2894).
index(coord(_2894,_2948,_2950),_2894).
index(velocity(_2894,_2948,_2950,_2952),_2894).
index(trawlingMovement(_2894)=true,_2894).
index(trawlingMovement(_2894)=false,_2894).
index(proximity(_2894,_2954)=true,_2894).


cachingOrder2(_3446, proximity(_3446,_3448)=true) :- % level in dependency graph: 1, processing order in component: 1
     vpair(_3446,_3448).

cachingOrder2(_3424, change_in_heading(_3424)) :- % level in dependency graph: 1, processing order in component: 1
     vessel(_3424).

cachingOrder2(_3408, gap_start(_3408)) :- % level in dependency graph: 1, processing order in component: 1
     vessel(_3408).

cachingOrder2(_3392, change_in_speed_start(_3392)) :- % level in dependency graph: 1, processing order in component: 1
     vessel(_3392).

cachingOrder2(_3376, change_in_speed_end(_3376)) :- % level in dependency graph: 1, processing order in component: 1
     vessel(_3376).

cachingOrder2(_3360, stop_start(_3360)) :- % level in dependency graph: 1, processing order in component: 1
     vessel(_3360).

cachingOrder2(_3344, stop_end(_3344)) :- % level in dependency graph: 1, processing order in component: 1
     vessel(_3344).

cachingOrder2(_3328, slow_motion_start(_3328)) :- % level in dependency graph: 1, processing order in component: 1
     vessel(_3328).

cachingOrder2(_3312, slow_motion_end(_3312)) :- % level in dependency graph: 1, processing order in component: 1
     vessel(_3312).

cachingOrder2(_3296, gap_end(_3296)) :- % level in dependency graph: 1, processing order in component: 1
     vessel(_3296).

cachingOrder2(_3278, entersArea(_3278,_3280)) :- % level in dependency graph: 1, processing order in component: 1
     vessel(_3278),areaType(_3280).

cachingOrder2(_3260, leavesArea(_3260,_3262)) :- % level in dependency graph: 1, processing order in component: 1
     vessel(_3260),areaType(_3262).

cachingOrder2(_3240, coord(_3240,_3242,_3244)) :- % level in dependency graph: 1, processing order in component: 1
     vessel(_3240).

cachingOrder2(_3218, velocity(_3218,_3220,_3222,_3224)) :- % level in dependency graph: 1, processing order in component: 1
     vessel(_3218).

cachingOrder2(_4492, trawlingMovement(_4492)=true) :- % level in dependency graph: 2, processing order in component: 1
     vessel(_4492),vesselType(_4492,fishing).

cachingOrder2(_4492, trawlingMovement(_4492)=false) :- % level in dependency graph: 2, processing order in component: 2
     vessel(_4492),vesselType(_4492,fishing).

collectGrounds([change_in_heading(_2960), gap_start(_2960), change_in_speed_start(_2960), change_in_speed_end(_2960), stop_start(_2960), stop_end(_2960), slow_motion_start(_2960), slow_motion_end(_2960), gap_end(_2960), entersArea(_2960,_2974), leavesArea(_2960,_2974), coord(_2960,_2974,_2976), velocity(_2960,_2974,_2976,_2978)],vessel(_2960)).

collectGrounds([proximity(_2948,_2950)=true],vpair(_2948,_2950)).

dgrounded(trawlingMovement(_3094)=true, vessel(_3094)).
dgrounded(trawlingMovement(_3050)=false, vessel(_3050)).
