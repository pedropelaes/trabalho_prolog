tem(E,[E|_]).
tem(E,[P|R]):-E\==P,tem(E,R).
qtselementos([],0).
qtselementos([_|R],QTD):-qtselementos(R,QTDR),QTD is QTDR+1.

%curso(cc,nc).
curso(1,informatica).
curso(2,eletro_eletronica).
%materia(cm,nm,am).
materia(1,tecnicas_de_programacao,8).
materia(2,programacao_orientada_a_objetos,5).
materia(3,estruturas_de_dados,4).
materia(4,topicos_em_metodologias_de_programacao,3).
materia(5,circuitos_eletricos,4).
materia(6,eletronica_digital,5).
materia(7,arquitetura_computadores,6).
materia(8,microcontroladores,4).
%curriculo(cc,[_]).
curriculo(1,[1,2,3,4]).
curriculo(2,[5,6,7,8]).
%aluno(ra,na).
aluno(12808,jose).
aluno(12080,marcos).
aluno(12909,joao).
aluno(12090,ana).
%cursa(ra,cc).
cursa(12909,1).
cursa(12080,2).
cursa(12090,2).
%item(cm,sm,an,nt,fq).
%historico(ra,[item]).
historico(12808,[item(1,1,2012,3.0,0.77),item(1,2,2013,6.5,0.90),item(5,1,2014,8.0,0.80)]).
historico(12909,[item(1,1,2012,7.0,0.80),item(2,2,2013,8.5,0.80),item(3,1,2014,5.0,0.75)]).
historico(12080,[item(5,1,2012,6.0,0.70),item(5,2,2013,7.5,0.90),item(6,1,2014,5.0,0.90)]).
historico(12090,[item(7,1,2012,6.0,0.75),item(8,2,2014,8.0,0.89)]).
%passou
historico(12010,[item(1,1,2012,7.0,0.80),item(2,2,2013,8.5,0.80),item(3,1,2014,5.0,0.75),item(4,2,2014,5.0,0.75)]).

aprovado_em(CM,[item(CM,_,_,NT,FQ)|_]):-NT>=5.0,FQ>=0.75.
aprovado_em(CM,[_|R]):-aprovado_em(CM,R).
todas_aprovadas([],_).
todas_aprovadas([CM|R],H):-aprovado_em(CM,H),todas_aprovadas(R,H).
codigos_para_nomes([],[]).
codigos_para_nomes([CM|R],[NM|RN]):-materia(CM,NM,_),codigos_para_nomes(R,RN).

concluiu(RA,CC):-curriculo(CC,Materias),historico(RA,H),todas_aprovadas(Materias,H).

materias_faltantes([],_,[]).
materias_faltantes([CM|R],H,F):-aprovado_em(CM,H),!,materias_faltantes(R,H,F).
materias_faltantes([CM|R],H,[CM|F]):-materias_faltantes(R,H,F).
falta(RA,CC,OQUE):-curriculo(CC,Materias),historico(RA,H),materias_faltantes(Materias,H,CF),codigos_para_nomes(CF,OQUE).

aprovadas_extra_unicas([],_,_,[]).
aprovadas_extra_unicas([item(CM,_,_,NT,FQ)|R],OB,VS,[CM|E]):-NT>=5.0,FQ>=0.75,\+tem(CM,OB),\+tem(CM,VS),!,aprovadas_extra_unicas(R,OB,[CM|VS],E).
aprovadas_extra_unicas([_|R],OB,VS,E):-aprovadas_extra_unicas(R,OB,VS,E).
extra(RA,CC,QUAIS):-curriculo(CC,OB),historico(RA,H),aprovadas_extra_unicas(H,OB,[],CE),codigos_para_nomes(CE,QUAIS).

% Regra auxiliar para contar quantas matérias de uma lista o aluno foi aprovado
conta_aprovadas([], _, 0).
conta_aprovadas([CM|R], H, QTD) :- aprovado_em(CM, H), !, conta_aprovadas(R, H, QTDR), QTD is QTDR + 1.
conta_aprovadas([_|R], H, QTD) :- conta_aprovadas(R, H, QTD).

% Predicado principal do item 4 (CC, RA, QUANTO)
jafoi(CC,RA,QUANTO) :-
    curriculo(CC, Materias),
    historico(RA, H),
    qtselementos(Materias, TotalObrigatorias),
    conta_aprovadas(Materias, H, TotalAprovadas),
    TotalObrigatorias > 0, % Evita divisão por zero
    QUANTO is (TotalAprovadas / TotalObrigatorias) * 100.
