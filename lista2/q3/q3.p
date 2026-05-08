% --- DECLARACOES ---
% Onde esta a saida: s1, s2, s3
% Qual mensagem e verdadeira: m1, m2, m3

% --- AXIOMAS ---
% A saida esta em exatamente UMA passagem
fof(uma_saida, axiom, (s1 & ~s2 & ~s3) | (~s1 & s2 & ~s3) | (~s1 & ~s2 & s3)).

% Exatamente UMA mensagem e verdadeira
fof(uma_msg_verd, axiom, (m1 & ~m2 & ~m3) | (~m1 & m2 & ~m3) | (~m1 & ~m2 & m3)).

% I. A saida esta aqui.
fof(msg_1, axiom, m1 <=> s1).

% II. A saida nao esta aqui.
fof(msg_2, axiom, m2 <=> ~s2).

% III. A saida nao esta na passagem I.
fof(msg_3, axiom, m3 <=> ~s1).

% --- CONCLUSAO ---
% A saida esta na passagem II e a mensagem III e a verdadeira
fof(objetivo_3, conjecture, s2 & m3).