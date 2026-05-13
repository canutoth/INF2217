% --- DECLARACOES ---
% Culpabilidade no crime:
%   coz_culpado = O cozinheiro é culpado
%   gov_culpada = A governanta é culpada
%   mor_culpado = O mordomo é culpado

% --- AXIOMAS ---
% Se o cozinheiro e inocente, entao a governanta e culpada.
fof(regra1, axiom, ~coz_culpado => gov_culpada).

% Ou o mordomo e culpado ou a governanta e culpada, mas nao os dois.
fof(regra2, axiom, (mor_culpado | gov_culpada) & ~(mor_culpado & gov_culpada)).

% O mordomo nao e inocente (logo, e culpado).
fof(regra3, axiom, mor_culpado).

% --- CONCLUSAO ---
% O cozinheiro e o mordomo sao os culpados (Alternativa B)
fof(objetivo_1, conjecture, coz_culpado & mor_culpado & ~gov_culpada).