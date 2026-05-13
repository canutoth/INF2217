% --- DECLARACOES ---
% cavalo(X) = X e um cavalo
% animal(X) = X e um animal
% cabeca_de(X,Y) = X e a cabeca de Y

% --- AXIOMAS ---
% Cavalos sao animais
fof(cavalos_sao_animais, axiom, ![X] : (cavalo(X) => animal(X))).

% --- CONCLUSAO ---
% Cabeças de cavalos sao cabeças de animais
fof(objetivo_7, conjecture, ![X,Y] : ((cabeca_de(X,Y) & cavalo(Y)) => (cabeca_de(X,Y) & animal(Y)))).