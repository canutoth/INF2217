% --- DECLARACOES ---
% contribui_oxfam(X) = X contribui para a Oxfam
% morre_de_fome(X) = X morre de fome

% --- AXIOMAS ---
% Se ninguem contribui para a Oxfam, entao ha alguem que morre de fome
fof(ninguem_contribui_entao_alguem_morre, axiom, (~?[X] : contribui_oxfam(X)) => ?[Y] : morre_de_fome(Y)).

% --- CONCLUSAO ---
% Ha uma pessoa que morre de fome, se ela nao contribui para a Oxfam
fof(objetivo_9, conjecture, ?[X] : (~contribui_oxfam(X) => morre_de_fome(X))).