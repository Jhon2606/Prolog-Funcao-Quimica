% main.pl - ponto de entrada do módulo de identificação de funções químicas
:- ensure_loaded('funcoes_quimicas.pl').
:- ensure_loaded('sufixos.pl').
:- ensure_loaded('grupos_secundarios.pl').

% Saída completa pedida no enunciado:
% grupo principal, sufixo e grupos secundários
identifica(M) :-
    id_principal(M),
    id_sufixo(M),
    id_secundario(M).
