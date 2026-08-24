% =========================================================
% soma_quadrados/2
% Paradigma lógico: descrevemos O QUE é a soma dos quadrados
% de uma lista, não os passos de COMO calculá-la com um loop.
% Prolog resolve por casamento de padrões (pattern matching)
% e recursão, usando o mecanismo de backtracking do interpretador.
% =========================================================

% Caso-base: a soma dos quadrados de uma lista vazia é 0.
% Isso "ancora" a recursão, evitando que ela seja infinita.
soma_quadrados([], 0).

% Caso recursivo: para uma lista com Cabeça (H) e Cauda (T),
% a soma dos quadrados é o quadrado de H somado com a soma dos
% quadrados de T (chamada recursiva sobre o "resto" da lista).
%
%   H  = elemento atual (cabeça da lista)
%   T  = resto da lista (cauda)
%   Q  = H ao quadrado
%   Sr = soma dos quadrados do resto (T)
%   Soma = Q + Sr  (resultado final para essa chamada)
soma_quadrados([H|T], Soma) :-
    soma_quadrados(T, Sr),
    Q is H * H,
    Soma is Q + Sr.

% =========================================================
% Consulta de exemplo (rodar no interpretador SWI-Prolog):
%
%   ?- soma_quadrados([1,2,3,4], R).
%   R = 30.
%
% Como funciona o "desenrolar" da recursão para [1,2,3,4]:
%   soma_quadrados([1,2,3,4], R)
%     = 1*1 + soma_quadrados([2,3,4], R1)
%     = 1    + (2*2 + soma_quadrados([3,4], R2))
%     = 1    + 4    + (3*3 + soma_quadrados([4], R3))
%     = 1    + 4    + 9    + (4*4 + soma_quadrados([], 0))
%     = 1    + 4    + 9    + 16   + 0
%     = 30
% =========================================================

% Predicado auxiliar só para facilitar rodar e ver o resultado
% direto no console ao consultar o arquivo (opcional).
:- initialization(main).

main :-
    soma_quadrados([1,2,3,4], R),
    format("Soma dos quadrados: ~w~n", [R]).
