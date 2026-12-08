:- dynamic person/1.

initiatedAt(status(_102)=null, _112, -1, _120) :-
     _112=< -1,
     -1<_120.

initiatedAt(status(_112)=proposed, _158, _82, _164) :-
     happensAtIE(propose(_116,_112),_82),_158=<_82,_82<_164,
     holdsAtCyclic(_112,status(_112)=null,_82).

initiatedAt(status(_112)=proposed, _158, _82, _164) :-
     happensAtIE(propose(_116,_112),_82),_158=<_82,_82<_164,
     holdsAtCyclic(_112,status(_112)=null,_82).

initiatedAt(status(_112)=voting, _158, _82, _164) :-
     happensAtIE(second(_116,_112),_82),_158=<_82,_82<_164,
     holdsAtCyclic(_112,status(_112)=proposed,_82).

initiatedAt(status(_112)=voted, _170, _82, _176) :-
     happensAtIE(close_ballot(_116,_112),_82),_170=<_82,_82<_176,
     role_of(_116,chair),
     holdsAtCyclic(_112,status(_112)=voting,_82).

initiatedAt(status(_112)=voted, _170, _82, _176) :-
     happensAtIE(close_ballot(_116,_112),_82),_170=<_82,_82<_176,
     role_of(_116,chair),
     holdsAtCyclic(_112,status(_112)=voting,_82).

initiatedAt(status(_112)=null, _172, _82, _178) :-
     happensAtIE(declare(_116,_112,_120),_82),_172=<_82,_82<_178,
     role_of(_116,chair),
     holdsAtCyclic(_112,status(_112)=voted,_82).

initiatedAt(status(_112)=null, _172, _82, _178) :-
     happensAtIE(declare(_116,_112,_120),_82),_172=<_82,_82<_178,
     role_of(_116,chair),
     holdsAtCyclic(_112,status(_112)=voted,_82).

initiatedAt(voted(_112,_114)=_88, _156, _82, _162) :-
     happensAtIE(vote(_112,_114,_88),_82),_156=<_82,_82<_162,
     holdsAtProcessedSimpleFluent(_114,status(_114)=voting,_82).

initiatedAt(voted(_112,_114)=null, _140, _82, _146) :-
     happensAtProcessedSimpleFluent(_114,start(status(_114)=null),_82),
     _140=<_82,
     _82<_146.

initiatedAt(outcome(_112)=_88, _166, _82, _172) :-
     happensAtIE(declare(_116,_112,_88),_82),_166=<_82,_82<_172,
     holdsAtProcessedSimpleFluent(_112,status(_112)=voted,_82),
     role_of(_116,chair).

initiatedAt(auxPerCloseBallot(_112)=true, _138, _82, _144) :-
     happensAtProcessedSimpleFluent(_112,start(status(_112)=voting),_82),
     _138=<_82,
     _82<_144.

initiatedAt(auxPerCloseBallot(_112)=false, _138, _82, _144) :-
     happensAtProcessedSimpleFluent(_112,start(status(_112)=proposed),_82),
     _138=<_82,
     _82<_144.

initiatedAt(per(close_ballot(_116,_118))=true, _166, _82, _172) :-
     happensAtProcessedSimpleFluent(_118,end(auxPerCloseBallot(_118)=true),_82),_166=<_82,_82<_172,
     holdsAtProcessedSimpleFluent(_118,status(_118)=voting,_82).

initiatedAt(per(close_ballot(_116,_118))=false, _144, _82, _150) :-
     happensAtProcessedSimpleFluent(_118,start(status(_118)=voted),_82),
     _144=<_82,
     _82<_150.

initiatedAt(obl(declare(_116,_118,carried))=true, _138, _82, _144) :-
     happensAtProcessed(_118,auxMotionOutcomeEvent(_118,carried),_82),
     _138=<_82,
     _82<_144.

initiatedAt(obl(declare(_116,_118,carried))=false, _146, _82, _152) :-
     happensAtProcessedSimpleFluent(_118,start(status(_118)=null),_82),
     _146=<_82,
     _82<_152.

initiatedAt(sanctioned(_112)=true, _162, _82, _168) :-
     happensAtIE(close_ballot(_112,_118),_82),_162=<_82,_82<_168,
     \+holdsAtProcessedSimpleFluent(_112,per(close_ballot(_112,_118))=true,_82).

initiatedAt(sanctioned(_112)=true, _192, _82, _198) :-
     happensAtProcessedSimpleFluent(_126,end(status(_126)=voted),_82),_192=<_82,_82<_198,
     \+happensAtIE(declare(_112,_126,carried),_82),
     holdsAtProcessedSimpleFluent(_112,obl(declare(_112,_126,carried))=true,_82).

initiatedAt(sanctioned(_112)=true, _196, _82, _202) :-
     happensAtProcessedSimpleFluent(_126,end(status(_126)=voted),_82),_196=<_82,_82<_202,
     \+happensAtIE(declare(_112,_126,not_carried),_82),
     \+holdsAtProcessedSimpleFluent(_112,obl(declare(_112,_126,carried))=true,_82).

terminatedAt(outcome(_112)=_88, _138, _82, _144) :-
     happensAtProcessedSimpleFluent(_112,start(status(_112)=proposed),_82),
     _138=<_82,
     _82<_144.

holdsForSDFluent(pow(propose(_116,_118))=true,_82) :-
     holdsForProcessedSimpleFluent(_118,status(_118)=null,_82).

holdsForSDFluent(pow(second(_116,_118))=true,_82) :-
     holdsForProcessedSimpleFluent(_118,status(_118)=proposed,_82).

holdsForSDFluent(pow(vote(_116,_118))=true,_82) :-
     holdsForProcessedSimpleFluent(_118,status(_118)=voting,_82).

holdsForSDFluent(pow(close_ballot(_116,_118))=true,_82) :-
     holdsForProcessedSimpleFluent(_118,status(_118)=voting,_82).

holdsForSDFluent(pow(declare(_116,_118))=true,_82) :-
     holdsForProcessedSimpleFluent(_118,status(_118)=voted,_82).

happensAtEv(auxMotionOutcomeEvent(_100,carried),_82) :-
     happensAtProcessedSimpleFluent(_100,start(status(_100)=voted),_82),
     findall(_138,holdsAtProcessedSimpleFluent(_138,voted(_138,_100)=aye,_82),_148),
     length(_148,_154),
     findall(_138,holdsAtProcessedSimpleFluent(_138,voted(_138,_100)=nay,_82),_180),
     length(_180,_186),
     _154>=_186.

fi(status(_116)=proposed,status(_116)=null,10):-
     grounding(status(_116)=proposed),
     grounding(status(_116)=null).

fi(status(_116)=voting,status(_116)=voted,10):-
     grounding(status(_116)=voting),
     grounding(status(_116)=voted).

fi(status(_116)=voted,status(_116)=null,10):-
     grounding(status(_116)=voted),
     grounding(status(_116)=null).

fi(auxPerCloseBallot(_116)=true,auxPerCloseBallot(_116)=false,8):-
     grounding(auxPerCloseBallot(_116)=true),
     grounding(auxPerCloseBallot(_116)=false).

fi(sanctioned(_116)=true,sanctioned(_116)=false,4):-
     grounding(sanctioned(_116)=true),
     grounding(sanctioned(_116)=false).

grounding(propose(_448,_450)) :- 
     person(_448),motion(_450).

grounding(second(_448,_450)) :- 
     person(_448),motion(_450).

grounding(vote(_448,_450,_452)) :- 
     person(_448),motion(_450).

grounding(close_ballot(_448,_450)) :- 
     person(_448),motion(_450).

grounding(declare(_448,_450,_452)) :- 
     person(_448),motion(_450).

grounding(status(_454)=null) :- 
     queryMotion(_454).

grounding(status(_454)=proposed) :- 
     queryMotion(_454).

grounding(status(_454)=voting) :- 
     queryMotion(_454).

grounding(status(_454)=voted) :- 
     queryMotion(_454).

grounding(voted(_454,_456)=aye) :- 
     person(_454),role_of(_454,voter),queryMotion(_456).

grounding(voted(_454,_456)=nay) :- 
     person(_454),role_of(_454,voter),queryMotion(_456).

grounding(auxMotionOutcomeEvent(_448,_450)) :- 
     queryMotion(_448).

grounding(outcome(_454)=carried) :- 
     queryMotion(_454).

grounding(outcome(_454)=not_carried) :- 
     queryMotion(_454).

grounding(auxPerCloseBallot(_454)=true) :- 
     queryMotion(_454).

grounding(per(close_ballot(_458,_460))=true) :- 
     person(_458),role_of(_458,chair),queryMotion(_460).

grounding(obl(declare(_458,_460,carried))=true) :- 
     person(_458),role_of(_458,chair),queryMotion(_460).

grounding(sanctioned(_454)=true) :- 
     person(_454),role_of(_454,chair).

grounding(auxPerCloseBallot(_454)=false) :- 
     queryMotion(_454).

grounding(per(close_ballot(_458,_460))=false) :- 
     person(_458),role_of(_458,chair),queryMotion(_460).

grounding(obl(declare(_458,_460,carried))=false) :- 
     person(_458),role_of(_458,chair),queryMotion(_460).

grounding(sanctioned(_454)=false) :- 
     person(_454),role_of(_454,chair).

inputEntity(propose(_136,_138)).
inputEntity(second(_136,_138)).
inputEntity(close_ballot(_136,_138)).
inputEntity(declare(_136,_138,_140)).
inputEntity(vote(_136,_138,_140)).

outputEntity(status(_228)=proposed).
outputEntity(status(_228)=voting).
outputEntity(status(_228)=voted).
outputEntity(status(_228)=null).
outputEntity(voted(_228,_230)=aye).
outputEntity(voted(_228,_230)=nay).
outputEntity(voted(_228,_230)=null).
outputEntity(outcome(_228)=carried).
outputEntity(outcome(_228)=not_carried).
outputEntity(auxPerCloseBallot(_228)=true).
outputEntity(auxPerCloseBallot(_228)=false).
outputEntity(per(close_ballot(_232,_234))=true).
outputEntity(per(close_ballot(_232,_234))=false).
outputEntity(obl(declare(_232,_234,_236))=true).
outputEntity(obl(declare(_232,_234,_236))=false).
outputEntity(sanctioned(_228)=true).
outputEntity(sanctioned(_228)=false).
outputEntity(pow(propose(_232,_234))=true).
outputEntity(pow(second(_232,_234))=true).
outputEntity(pow(vote(_232,_234))=true).
outputEntity(pow(close_ballot(_232,_234))=true).
outputEntity(pow(declare(_232,_234))=true).
outputEntity(auxMotionOutcomeEvent(_222,_224)).

event(auxMotionOutcomeEvent(_416,_418)).
event(propose(_416,_418)).
event(second(_416,_418)).
event(close_ballot(_416,_418)).
event(declare(_416,_418,_420)).
event(vote(_416,_418,_420)).

simpleFluent(status(_514)=proposed).
simpleFluent(status(_514)=voting).
simpleFluent(status(_514)=voted).
simpleFluent(status(_514)=null).
simpleFluent(voted(_514,_516)=aye).
simpleFluent(voted(_514,_516)=nay).
simpleFluent(voted(_514,_516)=null).
simpleFluent(outcome(_514)=carried).
simpleFluent(outcome(_514)=not_carried).
simpleFluent(auxPerCloseBallot(_514)=true).
simpleFluent(auxPerCloseBallot(_514)=false).
simpleFluent(per(close_ballot(_518,_520))=true).
simpleFluent(per(close_ballot(_518,_520))=false).
simpleFluent(obl(declare(_518,_520,_522))=true).
simpleFluent(obl(declare(_518,_520,_522))=false).
simpleFluent(sanctioned(_514)=true).
simpleFluent(sanctioned(_514)=false).


sDFluent(pow(propose(_732,_734))=true).
sDFluent(pow(second(_732,_734))=true).
sDFluent(pow(vote(_732,_734))=true).
sDFluent(pow(close_ballot(_732,_734))=true).
sDFluent(pow(declare(_732,_734))=true).

index(auxMotionOutcomeEvent(_760,_814),_760).
index(propose(_760,_814),_760).
index(second(_760,_814),_760).
index(close_ballot(_760,_814),_760).
index(declare(_760,_814,_816),_760).
index(vote(_760,_814,_816),_760).
index(status(_760)=proposed,_760).
index(status(_760)=voting,_760).
index(status(_760)=voted,_760).
index(status(_760)=null,_760).
index(voted(_760,_820)=aye,_760).
index(voted(_760,_820)=nay,_760).
index(voted(_760,_820)=null,_760).
index(outcome(_760)=carried,_760).
index(outcome(_760)=not_carried,_760).
index(auxPerCloseBallot(_760)=true,_760).
index(auxPerCloseBallot(_760)=false,_760).
index(per(close_ballot(_760,_824))=true,_760).
index(per(close_ballot(_760,_824))=false,_760).
index(obl(declare(_760,_824,_826))=true,_760).
index(obl(declare(_760,_824,_826))=false,_760).
index(sanctioned(_760)=true,_760).
index(sanctioned(_760)=false,_760).
index(pow(propose(_760,_824))=true,_760).
index(pow(second(_760,_824))=true,_760).
index(pow(vote(_760,_824))=true,_760).
index(pow(close_ballot(_760,_824))=true,_760).
index(pow(declare(_760,_824))=true,_760).

cyclic(status(_1102)=proposed).
cyclic(status(_1102)=proposed).
cyclic(status(_1102)=voting).
cyclic(status(_1102)=voted).
cyclic(status(_1102)=voted).
cyclic(status(_1102)=null).
cyclic(status(_1102)=null).

cachingOrder2(_1344, propose(_1344,_1346)) :- % level in dependency graph: 1, processing order in component: 1
     person(_1344),motion(_1346).

cachingOrder2(_1326, second(_1326,_1328)) :- % level in dependency graph: 1, processing order in component: 1
     person(_1326),motion(_1328).

cachingOrder2(_1308, close_ballot(_1308,_1310)) :- % level in dependency graph: 1, processing order in component: 1
     person(_1308),motion(_1310).

cachingOrder2(_1288, declare(_1288,_1290,_1292)) :- % level in dependency graph: 1, processing order in component: 1
     person(_1288),motion(_1290).

cachingOrder2(_1268, vote(_1268,_1270,_1272)) :- % level in dependency graph: 1, processing order in component: 1
     person(_1268),motion(_1270).

cachingOrder2(_1868, status(_1868)=proposed) :- % level in dependency graph: 2, processing order in component: 1
     queryMotion(_1868).

cachingOrder2(_1884, status(_1884)=voting) :- % level in dependency graph: 2, processing order in component: 2
     queryMotion(_1884).

cachingOrder2(_1900, status(_1900)=voted) :- % level in dependency graph: 2, processing order in component: 3
     queryMotion(_1900).

cachingOrder2(_1916, status(_1916)=null) :- % level in dependency graph: 2, processing order in component: 4
     queryMotion(_1916).

cachingOrder2(_2500, voted(_2500,_2502)=nay) :- % level in dependency graph: 3, processing order in component: 1
     person(_2500),role_of(_2500,voter),queryMotion(_2502).

cachingOrder2(_2518, voted(_2518,_2520)=aye) :- % level in dependency graph: 3, processing order in component: 2
     person(_2518),role_of(_2518,voter),queryMotion(_2520).

cachingOrder2(_2444, outcome(_2444)=not_carried) :- % level in dependency graph: 3, processing order in component: 1
     queryMotion(_2444).

cachingOrder2(_2460, outcome(_2460)=carried) :- % level in dependency graph: 3, processing order in component: 2
     queryMotion(_2460).

cachingOrder2(_2406, auxPerCloseBallot(_2406)=true) :- % level in dependency graph: 3, processing order in component: 1
     queryMotion(_2406).

cachingOrder2(_2406, auxPerCloseBallot(_2406)=false) :- % level in dependency graph: 3, processing order in component: 2
     queryMotion(_2406).

cachingOrder2(_3108, per(close_ballot(_3108,_3110))=false) :- % level in dependency graph: 4, processing order in component: 1
     person(_3108),role_of(_3108,chair),queryMotion(_3110).

cachingOrder2(_3130, per(close_ballot(_3130,_3132))=true) :- % level in dependency graph: 4, processing order in component: 2
     person(_3130),role_of(_3130,chair),queryMotion(_3132).

cachingOrder2(_3080, auxMotionOutcomeEvent(_3080,_3082)) :- % level in dependency graph: 4, processing order in component: 1
     queryMotion(_3080).

cachingOrder2(_3564, obl(declare(_3564,_3566,_3730))=false) :- % level in dependency graph: 5, processing order in component: 1
     person(_3564),role_of(_3564,chair),queryMotion(_3566).

cachingOrder2(_3588, obl(declare(_3588,_3590,_3888))=true) :- % level in dependency graph: 5, processing order in component: 2
     person(_3588),role_of(_3588,chair),queryMotion(_3590).

cachingOrder2(_3978, sanctioned(_3978)=true) :- % level in dependency graph: 6, processing order in component: 1
     person(_3978),role_of(_3978,chair).

cachingOrder2(_3978, sanctioned(_3978)=false) :- % level in dependency graph: 6, processing order in component: 2
     person(_3978),role_of(_3978,chair).

collectGrounds([propose(_402,_416), second(_402,_416), close_ballot(_402,_416), declare(_402,_416,_418), vote(_402,_416,_418)],person(_402)).

dgrounded(voted(_1036,_1038)=aye, person(_1036)).
dgrounded(voted(_980,_982)=nay, person(_980)).
dgrounded(per(close_ballot(_796,_798))=true, person(_796)).
dgrounded(per(close_ballot(_736,_738))=false, person(_736)).
dgrounded(obl(declare(_674,_676,carried))=true, person(_674)).
dgrounded(obl(declare(_612,_614,carried))=false, person(_612)).
dgrounded(sanctioned(_564)=true, person(_564)).
dgrounded(sanctioned(_520)=false, person(_520)).
