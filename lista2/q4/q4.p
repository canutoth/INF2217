% --- DECLARACOES ---
% Quem quebrou a vidraça:
%   q_j = João quebrou a vidraça
%   q_e = Eduardo quebrou a vidraça
%   q_r = Ricardo quebrou a vidraça
%
% Quem diz a verdade:
%   v_j = João diz a verdade
%   v_e = Eduardo diz a verdade
%   v_r = Ricardo diz a verdade

% --- AXIOMAS ---
% Apenas UM dos tres quebrou a vidraca
fof(um_quebrou, axiom, (q_j & ~q_e & ~q_r) | (~q_j & q_e & ~q_r) | (~q_j & ~q_e & q_r)).

% Somente UM dos tres diz a verdade
fof(um_verdadeiro, axiom, (v_j & ~v_e & ~v_r) | (~v_j & v_e & ~v_r) | (~v_j & ~v_e & v_r)).

% A mae sabia que Eduardo estava mentindo
fof(eduardo_mente, axiom, ~v_e).

% Joao disse: "Foi Ricardo"
fof(fala_joao, axiom, v_j <=> q_r).

% Eduardo disse: "Fui eu"
fof(fala_eduardo, axiom, v_e <=> q_e).

% Ricardo disse: "Foi Eduardo"
fof(fala_ricardo, axiom, v_r <=> q_e).

% --- CONCLUSAO ---
% Ricardo, alem de mentir, quebrou a vidraca (Alternativa A)
fof(objetivo_4, conjecture, ~v_r & q_r).