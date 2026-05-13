% --- DECLARACOES ---
% homem(X) = X e um homem
% cidade(X) = X esta na cidade
% barbeia(X,Y) = X barbeia Y

% --- AXIOMAS ---
% Ha um homem na cidade que barbeia todos os homens da cidade que nao se barbeiam
fof(barbeiro, axiom, ?[X] : (homem(X) & cidade(X) & ![Y] : (((homem(Y) & cidade(Y) & ~barbeia(Y,Y)) => barbeia(X,Y))))).

% --- CONCLUSAO ---
% Existe um homem na cidade que se barbeia sozinho
fof(objetivo_6, conjecture, ?[X] : (homem(X) & cidade(X) & barbeia(X,X))).