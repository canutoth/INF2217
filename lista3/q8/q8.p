% --- DECLARACOES ---
% quadrado_perfeito(X) = X e um quadrado perfeito
% natural(X) = X e um numero natural
% fracao(X) = X e uma fracao
% raiz(X) = raiz quadrada de X

% --- AXIOMAS ---
% A raiz quadrada de um quadrado perfeito e um numero natural
fof(raiz_quadrado_perfeito, axiom, ![X] : (quadrado_perfeito(X) => natural(raiz(X)))).

% Nenhum numero natural e uma fracao
fof(natural_nao_fracao, axiom, ![X] : (natural(X) => ~fracao(X))).

% A raiz quadrada de um numero natural que nao seja um quadrado perfeito nao e uma fracao
fof(raiz_nao_quadrado_nao_fracao, axiom, ![X] : ((natural(X) & ~quadrado_perfeito(X)) => ~fracao(raiz(X)))).

% --- CONCLUSAO ---
% A raiz quadrada de um numero natural nao e uma fracao
fof(objetivo_8, conjecture, ![X] : (natural(X) => ~fracao(raiz(X)))).