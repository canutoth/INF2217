% --- DECLARACOES ---
% Cores das irmas (Ana, Maria, Claudia):
%   a_az = Ana está de azul
%   a_br = Ana está de branco
%   a_pr = Ana está de preto
%   m_az = Maria está de azul
%   m_br = Maria está de branco
%   m_pr = Maria está de preto
%   c_az = Claudia está de azul
%   c_br = Claudia está de branco
%   c_pr = Claudia está de preto
%
% Quem fala a verdade:
%   a_v = Ana fala a verdade
%   m_v = Maria fala a verdade
%   c_v = Claudia fala a verdade
%
% O que cada cor disse (a pessoa que veste aquela cor fala a verdade):
%   diz_az = A pessoa de azul fala a verdade
%   diz_br = A pessoa de branco fala a verdade
%   diz_pr = A pessoa de preto fala a verdade

% --- AXIOMAS ---
% Cada irma veste exatamente uma cor
fof(ana_cor, axiom, (a_az & ~a_br & ~a_pr) | (~a_az & a_br & ~a_pr) | (~a_az & ~a_br & a_pr)).
fof(mar_cor, axiom, (m_az & ~m_br & ~m_pr) | (~m_az & m_br & ~m_pr) | (~m_az & ~m_br & m_pr)).
fof(cla_cor, axiom, (c_az & ~c_br & ~c_pr) | (~c_az & c_br & ~c_pr) | (~c_az & ~c_br & c_pr)).

% Cada cor pertence a apenas uma pessoa
fof(az_mutex, axiom, (a_az => (~m_az & ~c_az)) & (m_az => (~a_az & ~c_az)) & (c_az => (~a_az & ~m_az))).
fof(br_mutex, axiom, (a_br => (~m_br & ~c_br)) & (m_br => (~a_br & ~c_br)) & (c_br => (~a_br & ~m_br))).
fof(pr_mutex, axiom, (a_pr => (~m_pr & ~c_pr)) & (m_pr => (~a_pr & ~c_pr)) & (c_pr => (~a_pr & ~m_pr))).

% Regras de sinceridade
fof(ana_verdade, axiom, a_v).
fof(cla_mentira, axiom, ~c_v).

% O que cada cor disse
fof(diz_azul, axiom, diz_az <=> a_br).
fof(diz_branco, axiom, diz_br <=> m_br).
fof(diz_preto, axiom, diz_pr <=> c_br).

% Conexao entre a cor vestida e se a pessoa falou a verdade
fof(ana_fala, axiom, (a_az => (a_v <=> diz_az)) & (a_br => (a_v <=> diz_br)) & (a_pr => (a_v <=> diz_pr))).
fof(mar_fala, axiom, (m_az => (m_v <=> diz_az)) & (m_br => (m_v <=> diz_br)) & (m_pr => (m_v <=> diz_pr))).
fof(cla_fala, axiom, (c_az => (c_v <=> diz_az)) & (c_br => (c_v <=> diz_br)) & (c_pr => (c_v <=> diz_pr))).

% --- CONCLUSAO ---
% Provar que Ana veste preto, Maria veste azul e Claudia veste branco
fof(objetivo_0, conjecture, a_pr & m_az & c_br).