:- multifile atomo/3.
:- multifile ligacaosimples/3.
:- multifile ligacaodupla/3.
:- multifile ligacaotripla/3.
/* Depois de carregar este arquivo e o arquivo da molécula:
     ?- id_principal(s1).            % imprime a função principal
     ?- grupo_principal(s1, Grupo).  % devolve o grupo no argumento*/

/* 1. Predicados auxiliares: A ligação é simétrica: ligacaosimples(m,c1,o1) vale o mesmo que ligacaosimples(m,o1,c1). Estas regras evitam depender da ordem em que o grupo escreveu os átomos*/
simples(M,A,B) :- ligacaosimples(M,A,B).
simples(M,A,B) :- ligacaosimples(M,B,A).

dupla(M,A,B) :- ligacaodupla(M,A,B).
dupla(M,A,B) :- ligacaodupla(M,B,A).

carbono(M,C)    :- atomo(M,C,carbono).
oxigenio(M,O)   :- atomo(M,O,oxigenio).
hidrogenio(M,H) :- atomo(M,H,hidrogenio).
nitrogenio(M,N) :- atomo(M,N,nitrogenio).

halogenio(fluor).
halogenio(cloro).
halogenio(bromo).
halogenio(iodo).

/* 2. Estrutura que caracteriza cada grupo funcional*/

% Ácido carboxílico: carboxila
acido(M) :-
    carbono(M,C),
    oxigenio(M,O1), dupla(M,C,O1),
    oxigenio(M,O2), simples(M,C,O2),
    O1 \= O2,
    hidrogenio(M,H), simples(M,O2,H).

% Aldeído: carbonila primária
aldeido(M) :-
    carbono(M,C),
    oxigenio(M,O), dupla(M,C,O),
    hidrogenio(M,H), simples(M,C,H),
    carbono(M,C2), simples(M,C,C2).

% Cetona: carbonila secundária
cetona(M) :-
    carbono(M,C),
    oxigenio(M,O), dupla(M,C,O),
    carbono(M,C1), simples(M,C,C1),
    carbono(M,C2), simples(M,C,C2),
    C1 \= C2.

% Amina primária:
amina(M) :-
    nitrogenio(M,N),
    carbono(M,C), simples(M,N,C),
    hidrogenio(M,H1), simples(M,N,H1),
    hidrogenio(M,H2), simples(M,N,H2),
    H1 \= H2.

% Amina secundária:
amina(M) :-
    nitrogenio(M,N),
    carbono(M,C1), simples(M,N,C1),
    carbono(M,C2), simples(M,N,C2),
    C1 \= C2,
    hidrogenio(M,H), simples(M,N,H).

% Amina terciária:
amina(M) :-
    nitrogenio(M,N),
    carbono(M,C1), simples(M,N,C1),
    carbono(M,C2), simples(M,N,C2),
    carbono(M,C3), simples(M,N,C3),
    C1 \= C2, C1 \= C3, C2 \= C3.

% Álcool: hidroxila
alcool(M) :-
    carbono(M,C), \+ dupla(M,C,_),
    oxigenio(M,O), simples(M,C,O),
    hidrogenio(M,H), simples(M,O,H).

% Haleto:
haleto(M) :-
    atomo(M,X,Elemento), halogenio(Elemento),
    carbono(M,C), simples(M,X,C).

/*3. Grupo principal, em ordem de prioridade: Ácido > Aldeído > Cetona > Amina > Álcool > Haleto*/
grupo_principal(M, 'Ácido Carboxílico') :- acido(M), !.
grupo_principal(M, 'Aldeído') :- aldeido(M), !.
grupo_principal(M, 'Cetona') :- cetona(M), !.
grupo_principal(M, 'Amina') :- amina(M), !.
grupo_principal(M, 'Álcool') :- alcool(M), !.
grupo_principal(M, 'Haleto') :- haleto(M), !.

/*4. Saída*/
id_principal(M) :-
    grupo_principal(M,Grupo), !,
    format('Função Principal: ~w~n',[Grupo]).
id_principal(_) :-
    write('Nenhum grupo funcional identificado.'), nl.
