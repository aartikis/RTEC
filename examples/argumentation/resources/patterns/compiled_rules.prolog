:- dynamic agent/1, proposition/1.

initiatedAt(premise(_106,_108)=f, _118, -1, _126) :-
     _118=< -1,
     -1<_126.

initiatedAt(potentially_timely=proponent, _112, -1, _120) :-
     _112=< -1,
     -1<_120.

initiatedAt(objActions(_106)=false, _116, -1, _124) :-
     _116=< -1,
     -1<_124.

initiatedAt(winning=none, _112, -1, _120) :-
     _112=< -1,
     -1<_120.

initiatedAt(timely_determiner=false, _112, -1, _120) :-
     _112=< -1,
     -1<_120.

initiatedAt(premise(_116,_118)=t, _208, _86, _214) :-
     happensAtIE(claim(_122,_118),_86),_208=<_86,_86<_214,
     roleOf(_122,_116),
     holdsAtCyclic(_116,premise(_116,_118)=f,_86),
     \+holdsAtCyclic(_116,objectionable(_116,claim,_118)=true,_86).

initiatedAt(premise(_116,_118)=self_claim_attempt, _204, _86, _210) :-
     happensAtIE(claim(_122,_118),_86),_204=<_86,_86<_210,
     roleOf(_122,_116),
     holdsAtCyclic(_116,premise(_116,_118)=f,_86),
     holdsAtCyclic(_116,objectionable(_116,claim,_118)=true,_86).

initiatedAt(premise(_116,_118)=f, _168, _86, _174) :-
     happensAtIE(object(claim,_116,_118),_86),_168=<_86,_86<_174,
     holdsAtCyclic(_116,premise(_116,_118)=self_claim_attempt,_86).

initiatedAt(premise(_116,_118)=u, _248, _86, _254) :-
     happensAtIE(claim(_122,_118),_86),_248=<_86,_86<_254,
     roleOf(_122,_136),
     \+_136=_116,
     holdsAtCyclic(_136,premise(_136,_118)=f,_86),
     holdsAtCyclic(_116,premise(_116,_118)=f,_86),
     \+holdsAtCyclic(_136,objectionable(_136,claim,_118)=true,_86).

initiatedAt(premise(_116,_118)=other_claim_attempt, _244, _86, _250) :-
     happensAtIE(claim(_122,_118),_86),_244=<_86,_86<_250,
     roleOf(_122,_136),
     \+_136=_116,
     holdsAtCyclic(_136,premise(_136,_118)=f,_86),
     holdsAtCyclic(_116,premise(_116,_118)=f,_86),
     holdsAtCyclic(_136,objectionable(_136,claim,_118)=true,_86).

initiatedAt(premise(_116,_118)=f, _184, _86, _190) :-
     happensAtIE(object(claim,_124,_118),_86),_184=<_86,_86<_190,
     \+_124=_116,
     holdsAtCyclic(_116,premise(_116,_118)=other_claim_attempt,_86).

initiatedAt(premise(_116,_118)=t, _208, _86, _214) :-
     happensAtIE(concede(_122,_118),_86),_208=<_86,_86<_214,
     roleOf(_122,_116),
     holdsAtCyclic(_116,premise(_116,_118)=u,_86),
     \+holdsAtCyclic(_116,objectionable(_116,concede,_118)=true,_86).

initiatedAt(premise(_116,_118)=concession_attempt, _204, _86, _210) :-
     happensAtIE(concede(_122,_118),_86),_204=<_86,_86<_210,
     roleOf(_122,_116),
     holdsAtCyclic(_116,premise(_116,_118)=u,_86),
     holdsAtCyclic(_116,objectionable(_116,concede,_118)=true,_86).

initiatedAt(premise(_116,_118)=u, _168, _86, _174) :-
     happensAtIE(object(concede,_116,_118),_86),_168=<_86,_86<_174,
     holdsAtCyclic(_116,premise(_116,_118)=concession_attempt,_86).

initiatedAt(premise(_116,_118)=f, _208, _86, _214) :-
     happensAtIE(retract(_122,_118),_86),_208=<_86,_86<_214,
     roleOf(_122,_116),
     holdsAtCyclic(_116,premise(_116,_118)=t,_86),
     \+holdsAtCyclic(_116,objectionable(_116,retract,_118)=true,_86).

initiatedAt(premise(_116,_118)=self_retraction_attempt, _204, _86, _210) :-
     happensAtIE(retract(_122,_118),_86),_204=<_86,_86<_210,
     roleOf(_122,_116),
     holdsAtCyclic(_116,premise(_116,_118)=t,_86),
     holdsAtCyclic(_116,objectionable(_116,retract,_118)=true,_86).

initiatedAt(premise(_116,_118)=t, _168, _86, _174) :-
     happensAtIE(object(retract,_116,_118),_86),_168=<_86,_86<_174,
     holdsAtCyclic(_116,premise(_116,_118)=self_retraction_attempt,_86).

initiatedAt(premise(_116,_118)=f, _248, _86, _254) :-
     happensAtIE(retract(_122,_118),_86),_248=<_86,_86<_254,
     roleOf(_122,_136),
     \+_136=_116,
     holdsAtCyclic(_136,premise(_136,_118)=t,_86),
     holdsAtCyclic(_116,premise(_116,_118)=u,_86),
     \+holdsAtCyclic(_136,objectionable(_136,retract,_118)=true,_86).

initiatedAt(premise(_116,_118)=other_retraction_attempt, _244, _86, _250) :-
     happensAtIE(retract(_122,_118),_86),_244=<_86,_86<_250,
     roleOf(_122,_136),
     \+_136=_116,
     holdsAtCyclic(_136,premise(_136,_118)=t,_86),
     holdsAtCyclic(_116,premise(_116,_118)=u,_86),
     holdsAtCyclic(_136,objectionable(_136,retract,_118)=true,_86).

initiatedAt(premise(_116,_118)=u, _184, _86, _190) :-
     happensAtIE(object(retract,_124,_118),_86),_184=<_86,_86<_190,
     \+_124=_116,
     holdsAtCyclic(_116,premise(_116,_118)=other_retraction_attempt,_86).

initiatedAt(premise(_116,_118)=f, _208, _86, _214) :-
     happensAtIE(deny(_122,_118),_86),_208=<_86,_86<_214,
     roleOf(_122,_116),
     holdsAtCyclic(_116,premise(_116,_118)=u,_86),
     \+holdsAtCyclic(_116,objectionable(_116,deny,_118)=true,_86).

initiatedAt(premise(_116,_118)=denial_attempt, _204, _86, _210) :-
     happensAtIE(deny(_122,_118),_86),_204=<_86,_86<_210,
     roleOf(_122,_116),
     holdsAtCyclic(_116,premise(_116,_118)=u,_86),
     holdsAtCyclic(_116,objectionable(_116,deny,_118)=true,_86).

initiatedAt(premise(_116,_118)=u, _168, _86, _174) :-
     happensAtIE(object(deny,_116,_118),_86),_168=<_86,_86<_174,
     holdsAtCyclic(_116,premise(_116,_118)=denial_attempt,_86).

initiatedAt(proper(_116,claim,_120)=true, _150, _86, _156) :-
     initiatedAt(premise(_116,_120)=f,_150,_86,_156).

initiatedAt(proper(_116,concede,_120)=true, _150, _86, _156) :-
     initiatedAt(premise(_116,_120)=u,_150,_86,_156).

initiatedAt(proper(_116,retract,_120)=true, _150, _86, _156) :-
     initiatedAt(premise(_116,_120)=t,_150,_86,_156).

initiatedAt(proper(_116,deny,_120)=true, _150, _86, _156) :-
     initiatedAt(premise(_116,_120)=u,_150,_86,_156).

initiatedAt(timely=_92, _152, _86, _158) :-
     initiatedAt(potentially_timely=_92,_152,_86,_158),
     \+holdsAtProcessedSimpleFluent(timely_determiner,timely_determiner=true,_86).

initiatedAt(objectionable(_116,claim,_120)=true, _196, _86, _202) :-
     initiatedAt(proper(_116,claim,_120)=true,_196,_86,_202),
     \+initiatedAt(timely=_116,_86),
     \+holdsAtProcessedSimpleFluent(timely,timely=_116,_86).

initiatedAt(objectionable(_116,concede,_120)=true, _174, _86, _180) :-
     initiatedAt(proper(_116,concede,_120)=true,_174,_86,_180),
     \+holdsAtProcessedSimpleFluent(timely,timely=_116,_86).

initiatedAt(objectionable(_116,retract,_120)=true, _174, _86, _180) :-
     initiatedAt(proper(_116,retract,_120)=true,_174,_86,_180),
     \+holdsAtProcessedSimpleFluent(timely,timely=_116,_86).

initiatedAt(objectionable(_116,deny,_120)=true, _174, _86, _180) :-
     initiatedAt(proper(_116,deny,_120)=true,_174,_86,_180),
     \+holdsAtProcessedSimpleFluent(timely,timely=_116,_86).

initiatedAt(objActions(_116)=true, _172, _86, _178) :-
     happensAtIE(claim(_120,_122),_86),_172=<_86,_86<_178,
     roleOf(_120,_116),
     holdsAtProcessedSimpleFluent(_116,objectionable(_116,claim,_122)=true,_86).

initiatedAt(objActions(_116)=true, _172, _86, _178) :-
     happensAtIE(concede(_120,_122),_86),_172=<_86,_86<_178,
     roleOf(_120,_116),
     holdsAtProcessedSimpleFluent(_116,objectionable(_116,concede,_122)=true,_86).

initiatedAt(objActions(_116)=true, _172, _86, _178) :-
     happensAtIE(retract(_120,_122),_86),_172=<_86,_86<_178,
     roleOf(_120,_116),
     holdsAtProcessedSimpleFluent(_116,objectionable(_116,retract,_122)=true,_86).

initiatedAt(objActions(_116)=true, _172, _86, _178) :-
     happensAtIE(deny(_120,_122),_86),_172=<_86,_86<_178,
     roleOf(_120,_116),
     holdsAtProcessedSimpleFluent(_116,objectionable(_116,deny,_122)=true,_86).

initiatedAt(sanctioned(_116)=true, _176, _86, _182) :-
     happensAtIE(claim(_116,_122),_86),_176=<_86,_86<_182,
     roleOf(_116,_134),
     \+holdsAtProcessedSDFluent(_134,per(_134,claim,_122)=true,_86).

initiatedAt(sanctioned(_116)=true, _176, _86, _182) :-
     happensAtIE(concede(_116,_122),_86),_176=<_86,_86<_182,
     roleOf(_116,_134),
     \+holdsAtProcessedSDFluent(_134,per(_134,concede,_122)=true,_86).

initiatedAt(sanctioned(_116)=true, _176, _86, _182) :-
     happensAtIE(retract(_116,_122),_86),_176=<_86,_86<_182,
     roleOf(_116,_134),
     \+holdsAtProcessedSDFluent(_134,per(_134,retract,_122)=true,_86).

initiatedAt(sanctioned(_116)=true, _176, _86, _182) :-
     happensAtIE(deny(_116,_122),_86),_176=<_86,_86<_182,
     roleOf(_116,_134),
     \+holdsAtProcessedSDFluent(_134,per(_134,deny,_122)=true,_86).

initiatedAt(winner=opponent, _162, _86, _168) :-
     happensAtIE(declare(_116,opponent),_86),_162=<_86,_86<_168,
     \+holdsAtProcessedSDFluent(opponent,objectionable_declare(opponent)=true,_86).

initiatedAt(winner=declaration_attempt_opponent, _162, _86, _168) :-
     happensAtIE(declare(_116,declaration_attempt_opponent),_86),_162=<_86,_86<_168,
     \+holdsAtProcessedSDFluent(declaration_attempt_opponent,objectionable_declare(declaration_attempt_opponent)=true,_86).

initiatedAt(winner=proponent, _162, _86, _168) :-
     happensAtIE(declare(_116,proponent),_86),_162=<_86,_86<_168,
     \+holdsAtProcessedSDFluent(proponent,objectionable_declare(proponent)=true,_86).

initiatedAt(winner=declaration_attempt_proponent, _162, _86, _168) :-
     happensAtIE(declare(_116,declaration_attempt_proponent),_86),_162=<_86,_86<_168,
     \+holdsAtProcessedSDFluent(declaration_attempt_proponent,objectionable_declare(declaration_attempt_proponent)=true,_86).

initiatedAt(winner=none, _162, _86, _168) :-
     happensAtIE(declare(_116,none),_86),_162=<_86,_86<_168,
     \+holdsAtProcessedSDFluent(none,objectionable_declare(none)=true,_86).

initiatedAt(winner=declaration_attempt_proponent, _158, _86, _164) :-
     happensAtIE(declare(_116,proponent),_86),_158=<_86,_86<_164,
     holdsAtProcessedSDFluent(proponent,objectionable_declare(proponent)=true,_86).

initiatedAt(winner=declaration_attempt_opponent, _158, _86, _164) :-
     happensAtIE(declare(_116,opponent),_86),_158=<_86,_86<_164,
     holdsAtProcessedSDFluent(opponent,objectionable_declare(opponent)=true,_86).

initiatedAt(winner=none, _148, _86, _154) :-
     happensAtIE(object_declare,_86),_148=<_86,_86<_154,
     holdsAtCyclic(winner,winner=declaration_attempt_proponent,_86).

initiatedAt(winner=none, _148, _86, _154) :-
     happensAtIE(object_declare,_86),_148=<_86,_86<_154,
     holdsAtCyclic(winner,winner=declaration_attempt_opponent,_86).

initiatedAt(sanctioned_determiner=true, _152, _86, _158) :-
     happensAtIE(declare(determiner,_118),_86),_152=<_86,_86<_158,
     holdsAtProcessedIE(_118,per_declare(_118)=true,_86).

terminatedAt(proper(_116,claim,_120)=true, _166, _86, _172) :-
     initiatedAt(premise(_116,_120)=_126,_166,_86,_172),
     \+_126=f.

terminatedAt(proper(_116,concede,_120)=true, _166, _86, _172) :-
     initiatedAt(premise(_116,_120)=_126,_166,_86,_172),
     \+_126=u.

terminatedAt(proper(_116,retract,_120)=true, _166, _86, _172) :-
     initiatedAt(premise(_116,_120)=_126,_166,_86,_172),
     \+_126=t.

terminatedAt(proper(_116,deny,_120)=true, _166, _86, _172) :-
     initiatedAt(premise(_116,_120)=_126,_166,_86,_172),
     \+_126=u.

terminatedAt(timely=_92, _146, _86, _152) :-
     initiatedAt(potentially_timely=_118,_146,_86,_152),
     \+_92=_118.

terminatedAt(timely=_92, _130, _86, _136) :-
     initiatedAt(timely_determiner=true,_130,_86,_136).

terminatedAt(objectionable(_116,claim,_120)=true, _152, _86, _158) :-
     terminatedAt(proper(_116,claim,_120)=true,_152,_86,_158).

terminatedAt(objectionable(_116,claim,_120)=true, _144, _86, _150) :-
     terminatedAt(timely=_116,_144,_86,_150).

terminatedAt(objectionable(_116,concede,_120)=true, _152, _86, _158) :-
     terminatedAt(proper(_116,concede,_120)=true,_152,_86,_158).

terminatedAt(objectionable(_116,concede,_120)=true, _144, _86, _150) :-
     terminatedAt(timely=_116,_144,_86,_150).

terminatedAt(objectionable(_116,retract,_120)=true, _152, _86, _158) :-
     terminatedAt(proper(_116,retract,_120)=true,_152,_86,_158).

terminatedAt(objectionable(_116,retract,_120)=true, _144, _86, _150) :-
     terminatedAt(timely=_116,_144,_86,_150).

terminatedAt(objectionable(_116,deny,_120)=true, _152, _86, _158) :-
     terminatedAt(proper(_116,deny,_120)=true,_152,_86,_158).

terminatedAt(objectionable(_116,deny,_120)=true, _144, _86, _150) :-
     terminatedAt(timely=_116,_144,_86,_150).

holdsForSDFluent(per(_116,claim,_120)=true,_86) :-
     holdsForProcessedSimpleFluent(_116,objectionable(_116,claim,_120)=true,_140),
     complement_all([_140],_152),
     holdsForProcessedSimpleFluent(_116,objActions(_116)=false,_168),
     union_all([_152,_168],_86).

holdsForSDFluent(per(_116,concede,_120)=true,_86) :-
     holdsForProcessedSimpleFluent(_116,objectionable(_116,concede,_120)=true,_140),
     complement_all([_140],_152),
     holdsForProcessedSimpleFluent(_116,objActions(_116)=false,_168),
     union_all([_152,_168],_86).

holdsForSDFluent(per(_116,retract,_120)=true,_86) :-
     holdsForProcessedSimpleFluent(_116,objectionable(_116,retract,_120)=true,_140),
     complement_all([_140],_152),
     holdsForProcessedSimpleFluent(_116,objActions(_116)=false,_168),
     union_all([_152,_168],_86).

holdsForSDFluent(per(_116,deny,_120)=true,_86) :-
     holdsForProcessedSimpleFluent(_116,objectionable(_116,deny,_120)=true,_140),
     complement_all([_140],_152),
     holdsForProcessedSimpleFluent(_116,objActions(_116)=false,_168),
     union_all([_152,_168],_86).

holdsForSDFluent(proper_declare(_116)=true,_86) :-
     holdsForProcessedSimpleFluent(winning,winning=_116,_128),
     holdsForProcessedSimpleFluent(winning,winning=none,_140),
     union_all([_128,_140],_158),
     holdsForProcessedSimpleFluent(winner,winner=_116,_170),
     relative_complement_all(_158,[_170],_86).

holdsForSDFluent(objectionable_declare(_116)=true,_86) :-
     holdsForProcessedSDFluent(_116,proper_declare(_116)=true,_132),
     holdsForProcessedSimpleFluent(timely_determiner,timely_determiner=true,_144),
     intersect_all([_132,_144],_162),
     complement_all([_162],_174),
     holdsForProcessedSimpleFluent(winner,winner=_116,_186),
     complement_all([_186],_198),
     intersect_all([_174,_198],_86).

holdsForSDFluent(obl_declare(_116)=true,_86) :-
     holdsForProcessedSimpleFluent(timely_determiner,timely_determiner=true,_128),
     holdsForProcessedSimpleFluent(winning,winning=_116,_140),
     holdsForProcessedSimpleFluent(winner,winner=_116,_152),
     complement_all([_152],_164),
     intersect_all([_128,_140,_164],_86).

fi(premise(_126,_128)=self_claim_attempt,premise(_126,_128)=t,_88):-
     objectionDeadline(_88),
     grounding(premise(_126,_128)=self_claim_attempt),
     grounding(premise(_126,_128)=t).

fi(premise(_126,_128)=other_claim_attempt,premise(_126,_128)=u,_88):-
     objectionDeadline(_88),
     grounding(premise(_126,_128)=other_claim_attempt),
     grounding(premise(_126,_128)=u).

fi(premise(_126,_128)=concession_attempt,premise(_126,_128)=t,_88):-
     objectionDeadline(_88),
     grounding(premise(_126,_128)=concession_attempt),
     grounding(premise(_126,_128)=t).

fi(premise(_126,_128)=self_retraction_attempt,premise(_126,_128)=f,_88):-
     objectionDeadline(_88),
     grounding(premise(_126,_128)=self_retraction_attempt),
     grounding(premise(_126,_128)=f).

fi(premise(_126,_128)=other_retraction_attempt,premise(_126,_128)=f,_88):-
     objectionDeadline(_88),
     grounding(premise(_126,_128)=other_retraction_attempt),
     grounding(premise(_126,_128)=f).

fi(premise(_126,_128)=denial_attempt,premise(_126,_128)=f,_88):-
     objectionDeadline(_88),
     grounding(premise(_126,_128)=denial_attempt),
     grounding(premise(_126,_128)=f).

fi(potentially_timely=proponent,potentially_timely=opponent,_88):-
     roundTimespan(_88),
     grounding(potentially_timely=proponent),
     grounding(potentially_timely=opponent).

fi(potentially_timely=opponent,potentially_timely=proponent,_88):-
     roundTimespan(_88),
     grounding(potentially_timely=opponent),
     grounding(potentially_timely=proponent).

fi(objActions(_126)=true,objActions(_126)=false,_88):-
     redFlagPeriod(_88),
     grounding(objActions(_126)=true),
     grounding(objActions(_126)=false).

fi(winning=none,winning=opponent,_88):-
     flip(_88),
     grounding(winning=none),
     grounding(winning=opponent).

fi(winning=proponent,winning=opponent,_88):-
     flip(_88),
     grounding(winning=proponent),
     grounding(winning=opponent).

fi(winning=opponent,winning=proponent,_88):-
     flip(_88),
     grounding(winning=opponent),
     grounding(winning=proponent).

fi(winner=declaration_attempt_proponent,winner=proponent,_88):-
     objectionDeadline(_88),
     grounding(winner=declaration_attempt_proponent),
     grounding(winner=proponent).

fi(winner=declaration_attempt_opponent,winner=opponent,_88):-
     objectionDeadline(_88),
     grounding(winner=declaration_attempt_opponent),
     grounding(winner=opponent).

fi(timely_determiner=false,timely_determiner=true,_88):-
     roundsNo(_132),roundTimespan(_136),_88 is _136*2*_132,
     grounding(timely_determiner=false),
     grounding(timely_determiner=true).

ft(sanctioned(_116)=true,_86):-
     sanctionPeriod(_86),
     grounding(sanctioned(_116)=true).

grounding(claim(_468,_470)) :- 
     agent(_468),roleOf(_468,_480),protagonistRole(_480),proposition(_470).

grounding(concede(_468,_470)) :- 
     agent(_468),roleOf(_468,_480),protagonistRole(_480),proposition(_470).

grounding(retract(_468,_470)) :- 
     agent(_468),roleOf(_468,_480),protagonistRole(_480),proposition(_470).

grounding(deny(_468,_470)) :- 
     agent(_468),roleOf(_468,_480),protagonistRole(_480),proposition(_470).

grounding(object(_468,_470,_472)) :- 
     action(_468),protagonistRole(_470),proposition(_472).

grounding(premise(_474,_476)=t) :- 
     protagonistRole(_474),proposition(_476).

grounding(premise(_474,_476)=u) :- 
     protagonistRole(_474),proposition(_476).

grounding(premise(_474,_476)=f) :- 
     protagonistRole(_474),proposition(_476).

grounding(premise(_474,_476)=self_claim_attempt) :- 
     protagonistRole(_474),proposition(_476).

grounding(premise(_474,_476)=other_claim_attempt) :- 
     protagonistRole(_474),proposition(_476).

grounding(premise(_474,_476)=concession_attempt) :- 
     protagonistRole(_474),proposition(_476).

grounding(premise(_474,_476)=self_retraction_attempt) :- 
     protagonistRole(_474),proposition(_476).

grounding(premise(_474,_476)=other_retraction_attempt) :- 
     protagonistRole(_474),proposition(_476).

grounding(premise(_474,_476)=denial_attempt) :- 
     protagonistRole(_474),proposition(_476).

grounding(proper(_474,_476,_478)=true) :- 
     protagonistRole(_474),action(_476),proposition(_478).

grounding(potentially_timely=_470) :- 
     protagonistRole(_470).

grounding(timely=_470) :- 
     protagonistRole(_470).

grounding(objectionable(_474,_476,_478)=true) :- 
     protagonistRole(_474),action(_476),proposition(_478).

grounding(objActions(_474)=true) :- 
     protagonistRole(_474).

grounding(objActions(_474)=false) :- 
     protagonistRole(_474).

grounding(per(_474,_476,_478)=true) :- 
     protagonistRole(_474),action(_476),proposition(_478).

grounding(sanctioned(_474)=true) :- 
     agent(_474).

grounding(declare(_468,_470)) :- 
     agent(_468),roleOf(_468,determiner),protagonistRole(_470).

grounding(winning=none).

grounding(winning=_470) :- 
     protagonistRole(_470).

grounding(winner=none).

grounding(winner=_470) :- 
     protagonistRole(_470).

grounding(winner=declaration_attempt_proponent).

grounding(winner=declaration_attempt_opponent).

grounding(proper_declare(_474)=true) :- 
     protagonistRole(_474).

grounding(timely_determiner=true).

grounding(timely_determiner=false).

grounding(objectionable_declare(_474)=true) :- 
     protagonistRole(_474).

grounding(per_declare(_474)=true) :- 
     protagonistRole(_474).

grounding(obl_declare(_474)=true) :- 
     protagonistRole(_474).

grounding(sanctioned_determiner=true).

ft(sanctioned(_482)=true,_322) :- 
     sanctionPeriod(_322).

p(objActions(_468)=true).

inputEntity(claim(_140,_142)).
inputEntity(object(_140,_142,_144)).
inputEntity(concede(_140,_142)).
inputEntity(retract(_140,_142)).
inputEntity(deny(_140,_142)).
inputEntity(declare(_140,_142)).
inputEntity(object_declare).
inputEntity(per_declare(_146)=true).

outputEntity(premise(_250,_252)=t).
outputEntity(premise(_250,_252)=self_claim_attempt).
outputEntity(premise(_250,_252)=f).
outputEntity(premise(_250,_252)=u).
outputEntity(premise(_250,_252)=other_claim_attempt).
outputEntity(premise(_250,_252)=concession_attempt).
outputEntity(premise(_250,_252)=self_retraction_attempt).
outputEntity(premise(_250,_252)=other_retraction_attempt).
outputEntity(premise(_250,_252)=denial_attempt).
outputEntity(proper(_250,_252,_254)=true).
outputEntity(timely=_246).
outputEntity(objectionable(_250,_252,_254)=true).
outputEntity(objActions(_250)=true).
outputEntity(sanctioned(_250)=true).
outputEntity(winner=none).
outputEntity(winner=declaration_attempt_proponent).
outputEntity(winner=declaration_attempt_opponent).
outputEntity(sanctioned_determiner=true).
outputEntity(potentially_timely=opponent).
outputEntity(potentially_timely=proponent).
outputEntity(objActions(_250)=false).
outputEntity(winning=opponent).
outputEntity(winning=proponent).
outputEntity(winner=proponent).
outputEntity(winner=opponent).
outputEntity(timely_determiner=true).
outputEntity(winning=none).
outputEntity(timely_determiner=false).
outputEntity(per(_250,_252,_254)=true).
outputEntity(proper_declare(_250)=true).
outputEntity(objectionable_declare(_250)=true).
outputEntity(obl_declare(_250)=true).

event(claim(_492,_494)).
event(object(_492,_494,_496)).
event(concede(_492,_494)).
event(retract(_492,_494)).
event(deny(_492,_494)).
event(declare(_492,_494)).
event(object_declare).

simpleFluent(premise(_596,_598)=t).
simpleFluent(premise(_596,_598)=self_claim_attempt).
simpleFluent(premise(_596,_598)=f).
simpleFluent(premise(_596,_598)=u).
simpleFluent(premise(_596,_598)=other_claim_attempt).
simpleFluent(premise(_596,_598)=concession_attempt).
simpleFluent(premise(_596,_598)=self_retraction_attempt).
simpleFluent(premise(_596,_598)=other_retraction_attempt).
simpleFluent(premise(_596,_598)=denial_attempt).
simpleFluent(proper(_596,_598,_600)=true).
simpleFluent(timely=_592).
simpleFluent(objectionable(_596,_598,_600)=true).
simpleFluent(objActions(_596)=true).
simpleFluent(sanctioned(_596)=true).
simpleFluent(winner=none).
simpleFluent(winner=declaration_attempt_proponent).
simpleFluent(winner=declaration_attempt_opponent).
simpleFluent(sanctioned_determiner=true).
simpleFluent(potentially_timely=opponent).
simpleFluent(potentially_timely=proponent).
simpleFluent(objActions(_596)=false).
simpleFluent(winning=opponent).
simpleFluent(winning=proponent).
simpleFluent(winner=proponent).
simpleFluent(winner=opponent).
simpleFluent(timely_determiner=true).
simpleFluent(winning=none).
simpleFluent(timely_determiner=false).


sDFluent(per(_876,_878,_880)=true).
sDFluent(proper_declare(_876)=true).
sDFluent(objectionable_declare(_876)=true).
sDFluent(obl_declare(_876)=true).
sDFluent(per_declare(_876)=true).

index(claim(_908,_962),_908).
index(object(_908,_962,_964),_908).
index(concede(_908,_962),_908).
index(retract(_908,_962),_908).
index(deny(_908,_962),_908).
index(declare(_908,_962),_908).
index(object_declare,object_declare).
index(premise(_908,_968)=t,_908).
index(premise(_908,_968)=self_claim_attempt,_908).
index(premise(_908,_968)=f,_908).
index(premise(_908,_968)=u,_908).
index(premise(_908,_968)=other_claim_attempt,_908).
index(premise(_908,_968)=concession_attempt,_908).
index(premise(_908,_968)=self_retraction_attempt,_908).
index(premise(_908,_968)=other_retraction_attempt,_908).
index(premise(_908,_968)=denial_attempt,_908).
index(proper(_908,_968,_970)=true,_908).
index(timely=_962,timely).
index(objectionable(_908,_968,_970)=true,_908).
index(objActions(_908)=true,_908).
index(sanctioned(_908)=true,_908).
index(winner=none,winner).
index(winner=declaration_attempt_proponent,winner).
index(winner=declaration_attempt_opponent,winner).
index(sanctioned_determiner=true,sanctioned_determiner).
index(potentially_timely=opponent,potentially_timely).
index(potentially_timely=proponent,potentially_timely).
index(objActions(_908)=false,_908).
index(winning=opponent,winning).
index(winning=proponent,winning).
index(winner=proponent,winner).
index(winner=opponent,winner).
index(timely_determiner=true,timely_determiner).
index(winning=none,winning).
index(timely_determiner=false,timely_determiner).
index(per(_908,_968,_970)=true,_908).
index(proper_declare(_908)=true,_908).
index(objectionable_declare(_908)=true,_908).
index(obl_declare(_908)=true,_908).
index(per_declare(_908)=true,_908).

cyclic(premise(_1322,_1324)=t).
cyclic(premise(_1322,_1324)=self_claim_attempt).
cyclic(premise(_1322,_1324)=f).
cyclic(premise(_1322,_1324)=u).
cyclic(premise(_1322,_1324)=other_claim_attempt).
cyclic(premise(_1322,_1324)=concession_attempt).
cyclic(premise(_1322,_1324)=self_retraction_attempt).
cyclic(premise(_1322,_1324)=other_retraction_attempt).
cyclic(premise(_1322,_1324)=denial_attempt).
cyclic(proper(_1322,_1324,_1326)=true).
cyclic(objectionable(_1322,_1324,_1326)=true).
cyclic(winner=none).
cyclic(winner=declaration_attempt_proponent).
cyclic(winner=declaration_attempt_opponent).
cyclic(potentially_timely=opponent).
cyclic(potentially_timely=proponent).
cyclic(winning=opponent).
cyclic(winning=opponent).
cyclic(winning=proponent).
cyclic(winning=proponent).
cyclic(winner=proponent).
cyclic(winner=opponent).
cyclic(winning=none).

cachingOrder2(potentially_timely, potentially_timely=opponent) :- % level in dependency graph: 1, processing order in component: 1
     protagonistRole(opponent).

cachingOrder2(potentially_timely, potentially_timely=proponent) :- % level in dependency graph: 1, processing order in component: 2
     protagonistRole(proponent).

cachingOrder2(winning, winning=none) :- % level in dependency graph: 1, processing order in component: 1
     true.

cachingOrder2(winning, winning=opponent) :- % level in dependency graph: 1, processing order in component: 2
     protagonistRole(opponent).

cachingOrder2(winning, winning=proponent) :- % level in dependency graph: 1, processing order in component: 3
     protagonistRole(proponent).

cachingOrder2(timely_determiner, timely_determiner=false) :- % level in dependency graph: 1, processing order in component: 1
     true.

cachingOrder2(timely_determiner, timely_determiner=true) :- % level in dependency graph: 1, processing order in component: 2
     true.

cachingOrder2(_1850, per_declare(_1850)=true) :- % level in dependency graph: 1, processing order in component: 1
     protagonistRole(_1850).

cachingOrder2(_1826, claim(_1826,_1828)) :- % level in dependency graph: 1, processing order in component: 1
     agent(_1826),roleOf(_1826,_2382),protagonistRole(_2382),proposition(_1828).

cachingOrder2(_1806, object(_1806,_1808,_1810)) :- % level in dependency graph: 1, processing order in component: 1
     action(_1806),protagonistRole(_1808),proposition(_1810).

cachingOrder2(_1788, concede(_1788,_1790)) :- % level in dependency graph: 1, processing order in component: 1
     agent(_1788),roleOf(_1788,_2598),protagonistRole(_2598),proposition(_1790).

cachingOrder2(_1770, retract(_1770,_1772)) :- % level in dependency graph: 1, processing order in component: 1
     agent(_1770),roleOf(_1770,_2704),protagonistRole(_2704),proposition(_1772).

cachingOrder2(_1752, deny(_1752,_1754)) :- % level in dependency graph: 1, processing order in component: 1
     agent(_1752),roleOf(_1752,_2810),protagonistRole(_2810),proposition(_1754).

cachingOrder2(_1734, declare(_1734,_1736)) :- % level in dependency graph: 1, processing order in component: 1
     agent(_1734),roleOf(_1734,determiner),protagonistRole(_1736).

cachingOrder2(winner, winner=none) :- % level in dependency graph: 2, processing order in component: 1
     true.

cachingOrder2(winner, winner=declaration_attempt_proponent) :- % level in dependency graph: 2, processing order in component: 2
     protagonistRole(declaration_attempt_proponent).

cachingOrder2(winner, winner=declaration_attempt_opponent) :- % level in dependency graph: 2, processing order in component: 3
     protagonistRole(declaration_attempt_opponent).

cachingOrder2(winner, winner=proponent) :- % level in dependency graph: 2, processing order in component: 4
     protagonistRole(proponent).

cachingOrder2(winner, winner=opponent) :- % level in dependency graph: 2, processing order in component: 5
     protagonistRole(opponent).

cachingOrder2(_3138, proper_declare(_3138)=true) :- % level in dependency graph: 2, processing order in component: 6
     protagonistRole(_3138).

cachingOrder2(_3154, objectionable_declare(_3154)=true) :- % level in dependency graph: 2, processing order in component: 7
     protagonistRole(_3154).

cachingOrder2(timely, timely=_3056) :- % level in dependency graph: 2, processing order in component: 1
     protagonistRole(_3056).

cachingOrder2(sanctioned_determiner, sanctioned_determiner=true) :- % level in dependency graph: 2, processing order in component: 1
     true.

cachingOrder2(_3716, premise(_3716,_3718)=t) :- % level in dependency graph: 3, processing order in component: 1
     protagonistRole(_3716),proposition(_3718).

cachingOrder2(_3734, premise(_3734,_3736)=self_claim_attempt) :- % level in dependency graph: 3, processing order in component: 2
     protagonistRole(_3734),proposition(_3736).

cachingOrder2(_3752, premise(_3752,_3754)=f) :- % level in dependency graph: 3, processing order in component: 3
     protagonistRole(_3752),proposition(_3754).

cachingOrder2(_3770, premise(_3770,_3772)=u) :- % level in dependency graph: 3, processing order in component: 4
     protagonistRole(_3770),proposition(_3772).

cachingOrder2(_3788, premise(_3788,_3790)=other_claim_attempt) :- % level in dependency graph: 3, processing order in component: 5
     protagonistRole(_3788),proposition(_3790).

cachingOrder2(_3806, premise(_3806,_3808)=concession_attempt) :- % level in dependency graph: 3, processing order in component: 6
     protagonistRole(_3806),proposition(_3808).

cachingOrder2(_3824, premise(_3824,_3826)=self_retraction_attempt) :- % level in dependency graph: 3, processing order in component: 7
     protagonistRole(_3824),proposition(_3826).

cachingOrder2(_3842, premise(_3842,_3844)=other_retraction_attempt) :- % level in dependency graph: 3, processing order in component: 8
     protagonistRole(_3842),proposition(_3844).

cachingOrder2(_3860, premise(_3860,_3862)=denial_attempt) :- % level in dependency graph: 3, processing order in component: 9
     protagonistRole(_3860),proposition(_3862).

cachingOrder2(_3878, proper(_3878,_3880,_3882)=true) :- % level in dependency graph: 3, processing order in component: 10
     protagonistRole(_3878),action(_3880),proposition(_3882).

cachingOrder2(_3898, objectionable(_3898,_3900,_3902)=true) :- % level in dependency graph: 3, processing order in component: 11
     protagonistRole(_3898),action(_3900),proposition(_3902).

cachingOrder2(_3694, obl_declare(_3694)=true) :- % level in dependency graph: 3, processing order in component: 1
     protagonistRole(_3694).

cachingOrder2(_5150, objActions(_5150)=true) :- % level in dependency graph: 4, processing order in component: 1
     protagonistRole(_5150).

cachingOrder2(_5150, objActions(_5150)=false) :- % level in dependency graph: 4, processing order in component: 2
     protagonistRole(_5150).

cachingOrder2(_5376, per(_5376,_5378,_5380)=true) :- % level in dependency graph: 5, processing order in component: 1
     protagonistRole(_5376),action(_5378),proposition(_5380).

cachingOrder2(_5572, sanctioned(_5572)=true) :- % level in dependency graph: 6, processing order in component: 1
     agent(_5572).

collectGrounds([claim(_624,_638), concede(_624,_638), retract(_624,_638), deny(_624,_638), declare(_624,_638)],agent(_624)).

collectGrounds([claim(_636,_614), object(_636,_638,_614), concede(_636,_614), retract(_636,_614), deny(_636,_614)],proposition(_614)).

dgrounded(premise(_1902,_1904)=t, proposition(_1904)).
dgrounded(premise(_1858,_1860)=self_claim_attempt, proposition(_1860)).
dgrounded(premise(_1814,_1816)=f, proposition(_1816)).
dgrounded(premise(_1770,_1772)=u, proposition(_1772)).
dgrounded(premise(_1726,_1728)=other_claim_attempt, proposition(_1728)).
dgrounded(premise(_1682,_1684)=concession_attempt, proposition(_1684)).
dgrounded(premise(_1638,_1640)=self_retraction_attempt, proposition(_1640)).
dgrounded(premise(_1594,_1596)=other_retraction_attempt, proposition(_1596)).
dgrounded(premise(_1550,_1552)=denial_attempt, proposition(_1552)).
dgrounded(proper(_1494,_1496,_1498)=true, proposition(_1498)).
dgrounded(objectionable(_1410,_1412,_1414)=true, proposition(_1414)).
dgrounded(sanctioned(_1346)=true, agent(_1346)).
dgrounded(per(_810,_812,_814)=true, proposition(_814)).
