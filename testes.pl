:- ensure_loaded('main.pl').

% Carrega todas as moleculas de teste (simples e compostas)
:- consult('molecula_*.pl').

% Codigos das moleculas testadas: s1..s12 (simples) e c1 (composta)
moleculas_teste([s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, s12, c1]).

% Roda identifica/1 em todas as moleculas de teste
testar_todas :-
    moleculas_teste(Lista),
    forall(member(M, Lista),
           (   format('--- ~w ---~n', [M]),
               identifica(M)
           )).
