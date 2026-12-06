:- ensure_loaded('funcoes_quimicas.pl').

% Sufixos definidos no enunciado
sufixo('Ácido Carboxílico', oico).
sufixo('Aldeído', al).
sufixo('Cetona', ona).
sufixo('Amina', amina).
sufixo('Álcool', ol).
sufixo('Haleto', eto).

% Identifica o sufixo a partir do grupo principal
sufixo_principal(M, Sufixo) :-
    grupo_principal(M, Grupo),
    sufixo(Grupo, Sufixo).

% Exibe o resultado
id_sufixo(M) :-
    sufixo_principal(M, Sufixo), !,
    format('Sufixo: ~w~n', [Sufixo]).
id_sufixo(_) :-
    write('Nenhum sufixo identificado.'), nl.
