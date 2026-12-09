:- ensure_loaded('funcoes_quimicas.pl').

% Grupos secundarios definidos no enunciado
secundario(M, 'Aldeído', oxo)     :- aldeido(M).
secundario(M, 'Cetona',  oxo)     :- cetona(M).
secundario(M, 'Amina',   amino)   :- amina(M).
secundario(M, 'Álcool',  hidroxi) :- alcool(M).
secundario(M, 'Haleto',  Nome)    :-
    atomo(M,X,Nome), halogenio(Nome),
    carbono(M,C), simples(M,X,C).

/* Para que um grupo secundário possa existir é preciso que exista um grupo primário acima na ordem de prioridade*/
grupo_secundario(M, Nome):-
    grupo_principal(M, Principal),
    secundario(M, Grupo, Nome),
    Grupo \= Principal.

% Exibe os grupos secundários
id_secundario(M) :-
    findall(N, grupo_secundario(M,N), L0),
    sort(L0, L),
    (   L == []
    ->  write('Nenhum grupo secundario identificado.'), nl
    ;   forall(member(S, L),
               format('Função Secundária: ~w~n', [S]))
    ).
