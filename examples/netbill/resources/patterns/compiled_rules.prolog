:- dynamic person/1, person_pair/2.

initiatedAt(quote(_108,_110,_112)=true, _134, _78, _140) :-
     happensAtIE(present_quote(_108,_110,_112,_122),_78),
     _134=<_78,
     _78<_140.

initiatedAt(contract(_108,_110,_112)=true, _220, _78, _226) :-
     happensAtIE(accept_quote(_110,_108,_112),_78),_220=<_78,_78<_226,
     holdsAtProcessedSimpleFluent(_108,quote(_108,_110,_112)=true,_78),
     \+holdsAtCyclic(_108,suspended(_108,merchant)=true,_78),
     \+holdsAtCyclic(_110,suspended(_110,consumer)=true,_78).

initiatedAt(per(present_quote(_112,_114))=false, _136, _78, _142) :-
     happensAtIE(present_quote(_112,_114,_122,_124),_78),
     _136=<_78,
     _78<_142.

initiatedAt(per(present_quote(_112,_114))=true, _134, _78, _140) :-
     happensAtIE(request_quote(_114,_112,_122),_78),
     _134=<_78,
     _78<_140.

initiatedAt(obl(send_EPO(_112,iServer,_116))=false, _150, _78, _156) :-
     happensAtIE(send_EPO(_112,iServer,_116,_126),_78),_150=<_78,_78<_156,
     price(_116,_126).

initiatedAt(obl(send_goods(_112,iServer,_116))=false, _166, _78, _172) :-
     happensAtIE(send_goods(_112,iServer,_116,_126,_128),_78),_166=<_78,_78<_172,
     decrypt(_126,_128,_142),
     meets(_142,_116).

initiatedAt(suspended(_108,merchant)=true, _166, _78, _172) :-
     happensAtIE(present_quote(_108,_116,_118,_120),_78),_166=<_78,_78<_172,
     holdsAtProcessedSimpleFluent(_108,per(present_quote(_108,_116))=false,_78).

initiatedAt(obl(send_EPO(_120,iServer,_124))=true, _78, _80, _82) :-
     initiatedAt(contract(_134,_120,_124)=true,_78,_80,_82).

initiatedAt(obl(send_goods(_120,iServer,_124))=true, _78, _80, _82) :-
     initiatedAt(contract(_120,_136,_124)=true,_78,_80,_82).

initiatedAt(obl(send_EPO(_120,iServer,_124))=false, _78, _80, _82) :-
     initiatedAt(contract(_134,_120,_124)=false,_78,_80,_82).

initiatedAt(obl(send_goods(_120,iServer,_124))=false, _78, _80, _82) :-
     initiatedAt(contract(_120,_136,_124)=false,_78,_80,_82).

initiatedAt(suspended(_116,merchant)=true, _78, _80, _82) :-
     initiatedAt(contract(_116,_130,_132)=false,_78,_80,_82),
     holdsAtCyclic(_116,obl(send_goods(_116,iServer,_132))=true,_80).

initiatedAt(suspended(_116,consumer)=true, _78, _80, _82) :-
     initiatedAt(contract(_128,_116,_132)=false,_78,_80,_82),
     holdsAtCyclic(_116,obl(send_EPO(_116,iServer,_132))=true,_80).

terminatedAt(quote(_108,_110,_112)=true, _132, _78, _138) :-
     happensAtIE(accept_quote(_110,_108,_112),_78),
     _132=<_78,
     _78<_138.

holdsForSDFluent(pow(accept_quote(_112,_114,_116))=true,_78) :-
     holdsForProcessedSimpleFluent(_114,quote(_114,_112,_116)=true,_136),
     holdsForProcessedSimpleFluent(_112,suspended(_112,consumer)=true,_154),
     holdsForProcessedSimpleFluent(_114,suspended(_114,merchant)=true,_172),
     relative_complement_all(_136,[_154,_172],_78).

fi(quote(_112,_114,_116)=true,quote(_112,_114,_116)=false,5):-
     grounding(quote(_112,_114,_116)=true),
     grounding(quote(_112,_114,_116)=false).

fi(contract(_112,_114,_116)=true,contract(_112,_114,_116)=false,5):-
     grounding(contract(_112,_114,_116)=true),
     grounding(contract(_112,_114,_116)=false).

fi(per(present_quote(_116,_118))=false,per(present_quote(_116,_118))=true,10):-
     grounding(per(present_quote(_116,_118))=false),
     grounding(per(present_quote(_116,_118))=true).

fi(suspended(_112,_114)=true,suspended(_112,_114)=false,3):-
     grounding(suspended(_112,_114)=true),
     grounding(suspended(_112,_114)=false).

grounding(request_quote(_448,_450,_452)) :- 
     person_pair(_450,_448).

grounding(present_quote(_448,_450,_452,_454)) :- 
     person_pair(_448,_450).

grounding(accept_quote(_448,_450,_452)) :- 
     person_pair(_450,_448).

grounding(send_EPO(_448,_450,_452,_454)) :- 
     person(_448).

grounding(send_goods(_448,_450,_452,_454,_456)) :- 
     person(_448).

grounding(suspended(_454,_456)=true) :- 
     person(_454),role_of(_454,_456).

grounding(suspended(_454,_456)=false) :- 
     person(_454),role_of(_454,_456).

grounding(quote(_454,_456,_458)=true) :- 
     person_pair(_454,_456),role_of(_456,consumer),role_of(_454,merchant),\+_454=_456,queryGoodsDescription(_458).

grounding(quote(_454,_456,_458)=false) :- 
     person_pair(_454,_456),role_of(_456,consumer),role_of(_454,merchant),\+_454=_456,queryGoodsDescription(_458).

grounding(contract(_454,_456,_458)=true) :- 
     person_pair(_454,_456),role_of(_454,merchant),role_of(_456,consumer),\+_454=_456,queryGoodsDescription(_458).

grounding(contract(_454,_456,_458)=false) :- 
     person_pair(_454,_456),role_of(_454,merchant),role_of(_456,consumer),\+_454=_456,queryGoodsDescription(_458).

grounding(pow(accept_quote(_458,_460,_462))=true) :- 
     person_pair(_460,_458),role_of(_460,merchant),role_of(_458,consumer),\+_458=_460,queryGoodsDescription(_462).

grounding(per(present_quote(_458,_460))=false) :- 
     person_pair(_458,_460),role_of(_458,merchant),role_of(_460,consumer),\+_460=_458.

grounding(per(present_quote(_458,_460))=true) :- 
     person_pair(_458,_460),role_of(_458,merchant),role_of(_460,consumer),\+_460=_458.

grounding(obl(send_EPO(_458,iServer,_462))=true) :- 
     person(_458),role_of(_458,consumer),queryGoodsDescription(_462).

grounding(obl(send_goods(_458,iServer,_462))=true) :- 
     person(_458),role_of(_458,merchant),queryGoodsDescription(_462).

grounding(obl(send_EPO(_458,iServer,_462))=false) :- 
     person(_458),role_of(_458,consumer),queryGoodsDescription(_462).

grounding(obl(send_goods(_458,iServer,_462))=false) :- 
     person(_458),role_of(_458,merchant),queryGoodsDescription(_462).

p(quote(_448,_450,_452)=true).

p(per(present_quote(_452,_454))=false).

p(suspended(_448,_450)=true).

inputEntity(present_quote(_132,_134,_136,_138)).
inputEntity(accept_quote(_132,_134,_136)).
inputEntity(request_quote(_132,_134,_136)).
inputEntity(send_EPO(_132,_134,_136,_138)).
inputEntity(send_goods(_132,_134,_136,_138,_140)).

outputEntity(quote(_224,_226,_228)=true).
outputEntity(contract(_224,_226,_228)=true).
outputEntity(per(present_quote(_228,_230))=false).
outputEntity(per(present_quote(_228,_230))=true).
outputEntity(obl(send_EPO(_228,_230,_232))=false).
outputEntity(obl(send_goods(_228,_230,_232))=false).
outputEntity(suspended(_224,_226)=true).
outputEntity(obl(send_EPO(_228,_230,_232))=true).
outputEntity(obl(send_goods(_228,_230,_232))=true).
outputEntity(quote(_224,_226,_228)=false).
outputEntity(contract(_224,_226,_228)=false).
outputEntity(suspended(_224,_226)=false).
outputEntity(pow(accept_quote(_228,_230,_232))=true).

event(present_quote(_352,_354,_356,_358)).
event(accept_quote(_352,_354,_356)).
event(request_quote(_352,_354,_356)).
event(send_EPO(_352,_354,_356,_358)).
event(send_goods(_352,_354,_356,_358,_360)).

simpleFluent(quote(_444,_446,_448)=true).
simpleFluent(contract(_444,_446,_448)=true).
simpleFluent(per(present_quote(_448,_450))=false).
simpleFluent(per(present_quote(_448,_450))=true).
simpleFluent(obl(send_EPO(_448,_450,_452))=false).
simpleFluent(obl(send_goods(_448,_450,_452))=false).
simpleFluent(suspended(_444,_446)=true).
simpleFluent(obl(send_EPO(_448,_450,_452))=true).
simpleFluent(obl(send_goods(_448,_450,_452))=true).
simpleFluent(quote(_444,_446,_448)=false).
simpleFluent(contract(_444,_446,_448)=false).
simpleFluent(suspended(_444,_446)=false).


sDFluent(pow(accept_quote(_632,_634,_636))=true).

index(present_quote(_636,_690,_692,_694),_636).
index(accept_quote(_636,_690,_692),_636).
index(request_quote(_636,_690,_692),_636).
index(send_EPO(_636,_690,_692,_694),_636).
index(send_goods(_636,_690,_692,_694,_696),_636).
index(quote(_636,_696,_698)=true,_636).
index(contract(_636,_696,_698)=true,_636).
index(per(present_quote(_636,_700))=false,_636).
index(per(present_quote(_636,_700))=true,_636).
index(obl(send_EPO(_636,_700,_702))=false,_636).
index(obl(send_goods(_636,_700,_702))=false,_636).
index(suspended(_636,_696)=true,_636).
index(obl(send_EPO(_636,_700,_702))=true,_636).
index(obl(send_goods(_636,_700,_702))=true,_636).
index(quote(_636,_696,_698)=false,_636).
index(contract(_636,_696,_698)=false,_636).
index(suspended(_636,_696)=false,_636).
index(pow(accept_quote(_636,_700,_702))=true,_636).

cyclic(contract(_918,_920,_922)=true).
cyclic(suspended(_918,_920)=true).
cyclic(obl(send_EPO(_922,_924,_926))=true).
cyclic(obl(send_goods(_922,_924,_926))=true).
cyclic(contract(_918,_920,_922)=false).
cyclic(suspended(_918,_920)=false).

cachingOrder2(_1182, present_quote(_1182,_1184,_1186,_1188)) :- % level in dependency graph: 1, processing order in component: 1
     person_pair(_1182,_1184).

cachingOrder2(_1162, accept_quote(_1162,_1164,_1166)) :- % level in dependency graph: 1, processing order in component: 1
     person_pair(_1164,_1162).

cachingOrder2(_1142, request_quote(_1142,_1144,_1146)) :- % level in dependency graph: 1, processing order in component: 1
     person_pair(_1144,_1142).

cachingOrder2(_1120, send_EPO(_1120,_1122,_1124,_1126)) :- % level in dependency graph: 1, processing order in component: 1
     person(_1120).

cachingOrder2(_1096, send_goods(_1096,_1098,_1100,_1102,_1104)) :- % level in dependency graph: 1, processing order in component: 1
     person(_1096).

cachingOrder2(_1828, quote(_1828,_1830,_1832)=true) :- % level in dependency graph: 2, processing order in component: 1
     person_pair(_1828,_1830),role_of(_1830,consumer),role_of(_1828,merchant),\+_1828=_1830,queryGoodsDescription(_1832).

cachingOrder2(_1828, quote(_1828,_1830,_1832)=false) :- % level in dependency graph: 2, processing order in component: 2
     person_pair(_1828,_1830),role_of(_1830,consumer),role_of(_1828,merchant),\+_1828=_1830,queryGoodsDescription(_1832).

cachingOrder2(_1782, per(present_quote(_1782,_1784))=false) :- % level in dependency graph: 2, processing order in component: 1
     person_pair(_1782,_1784),role_of(_1782,merchant),role_of(_1784,consumer),\+_1784=_1782.

cachingOrder2(_1782, per(present_quote(_1782,_1784))=true) :- % level in dependency graph: 2, processing order in component: 2
     person_pair(_1782,_1784),role_of(_1782,merchant),role_of(_1784,consumer),\+_1784=_1782.

cachingOrder2(_2554, contract(_2554,_2556,_2558)=true) :- % level in dependency graph: 3, processing order in component: 1
     person_pair(_2554,_2556),role_of(_2554,merchant),role_of(_2556,consumer),\+_2554=_2556,queryGoodsDescription(_2558).

cachingOrder2(_2574, contract(_2574,_2576,_2578)=false) :- % level in dependency graph: 3, processing order in component: 2
     person_pair(_2574,_2576),role_of(_2574,merchant),role_of(_2576,consumer),\+_2574=_2576,queryGoodsDescription(_2578).

cachingOrder2(_2598, obl(send_EPO(_2598,_3150,_2602))=false) :- % level in dependency graph: 3, processing order in component: 3
     person(_2598),role_of(_2598,consumer),queryGoodsDescription(_2602).

cachingOrder2(_2622, obl(send_EPO(_2622,_3308,_2626))=true) :- % level in dependency graph: 3, processing order in component: 4
     person(_2622),role_of(_2622,consumer),queryGoodsDescription(_2626).

cachingOrder2(_2646, obl(send_goods(_2646,_3466,_2650))=false) :- % level in dependency graph: 3, processing order in component: 5
     person(_2646),role_of(_2646,merchant),queryGoodsDescription(_2650).

cachingOrder2(_2670, obl(send_goods(_2670,_3624,_2674))=true) :- % level in dependency graph: 3, processing order in component: 6
     person(_2670),role_of(_2670,merchant),queryGoodsDescription(_2674).

cachingOrder2(_2690, suspended(_2690,_2692)=true) :- % level in dependency graph: 3, processing order in component: 7
     person(_2690),role_of(_2690,_2692).

cachingOrder2(_2708, suspended(_2708,_2710)=false) :- % level in dependency graph: 3, processing order in component: 8
     person(_2708),role_of(_2708,_2710).

cachingOrder2(_3920, pow(accept_quote(_3920,_3922,_3924))=true) :- % level in dependency graph: 4, processing order in component: 1
     person_pair(_3922,_3920),role_of(_3922,merchant),role_of(_3920,consumer),\+_3920=_3922,queryGoodsDescription(_3924).

collectGrounds([send_EPO(_380,_394,_396,_398), send_goods(_380,_394,_396,_398,_400)],person(_380)).

collectGrounds([present_quote(_368,_370,_396,_398), accept_quote(_370,_368,_396), request_quote(_370,_368,_396)],person_pair(_368,_370)).

dgrounded(quote(_1326,_1328,_1330)=true, person_pair(_1326,_1328)).
dgrounded(contract(_1238,_1240,_1242)=true, person_pair(_1238,_1240)).
dgrounded(per(present_quote(_1162,_1164))=false, person_pair(_1162,_1164)).
dgrounded(per(present_quote(_1082,_1084))=true, person_pair(_1082,_1084)).
dgrounded(obl(send_EPO(_1020,iServer,_1024))=false, person(_1020)).
dgrounded(obl(send_goods(_958,iServer,_962))=false, person(_958)).
dgrounded(suspended(_908,_910)=true, person(_908)).
dgrounded(obl(send_EPO(_850,iServer,_854))=true, person(_850)).
dgrounded(obl(send_goods(_788,iServer,_792))=true, person(_788)).
dgrounded(quote(_696,_698,_700)=false, person_pair(_696,_698)).
dgrounded(contract(_608,_610,_612)=false, person_pair(_608,_610)).
dgrounded(suspended(_562,_564)=false, person(_562)).
dgrounded(pow(accept_quote(_474,_476,_478))=true, person_pair(_476,_474)).
