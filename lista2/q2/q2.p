% --- DECLARACOES ---
% Carros de cada pessoa (Arthur=a, Bernardo=b, Cesar=c):
%   a_br = Arthur tem carro Brasília      | b_br = Bernardo tem carro Brasília  | c_br = Cesar tem carro Brasília
%   a_pa = Arthur tem carro Parati        | b_pa = Bernardo tem carro Parati    | c_pa = Cesar tem carro Parati
%   a_sa = Arthur tem carro Santana       | b_sa = Bernardo tem carro Santana   | c_sa = Cesar tem carro Santana
%
% Cores de cada pessoa:
%   a_cz = Arthur tem cor Cinza           | b_cz = Bernardo tem cor Cinza       | c_cz = Cesar tem cor Cinza
%   a_ve = Arthur tem cor Verde           | b_ve = Bernardo tem cor Verde       | c_ve = Cesar tem cor Verde
%   a_az = Arthur tem cor Azul            | b_az = Bernardo tem cor Azul        | c_az = Cesar tem cor Azul

% --- AXIOMAS ---
% Cada pessoa tem exatamente 1 carro
fof(a_carro, axiom, (a_br & ~a_pa & ~a_sa) | (~a_br & a_pa & ~a_sa) | (~a_br & ~a_pa & a_sa)).
fof(b_carro, axiom, (b_br & ~b_pa & ~b_sa) | (~b_br & b_pa & ~b_sa) | (~b_br & ~b_pa & b_sa)).
fof(c_carro, axiom, (c_br & ~c_pa & ~c_sa) | (~c_br & c_pa & ~c_sa) | (~c_br & ~c_pa & c_sa)).

% Cada pessoa tem exatamente 1 cor
fof(a_cor, axiom, (a_cz & ~a_ve & ~a_az) | (~a_cz & a_ve & ~a_az) | (~a_cz & ~a_ve & a_az)).
fof(b_cor, axiom, (b_cz & ~b_ve & ~b_az) | (~b_cz & b_ve & ~b_az) | (~b_cz & ~b_ve & b_az)).
fof(c_cor, axiom, (c_cz & ~c_ve & ~c_az) | (~c_cz & c_ve & ~c_az) | (~c_cz & ~c_ve & c_az)).

% Ninguem tem o mesmo carro
fof(br_mutex, axiom, (a_br => (~b_br & ~c_br)) & (b_br => (~a_br & ~c_br)) & (c_br => (~a_br & ~b_br))).
fof(pa_mutex, axiom, (a_pa => (~b_pa & ~c_pa)) & (b_pa => (~a_pa & ~c_pa)) & (c_pa => (~a_pa & ~b_pa))).
fof(sa_mutex, axiom, (a_sa => (~b_sa & ~c_sa)) & (b_sa => (~a_sa & ~c_sa)) & (c_sa => (~a_sa & ~b_sa))).

% Ninguem tem a mesma cor
fof(cz_mutex, axiom, (a_cz => (~b_cz & ~c_cz)) & (b_cz => (~a_cz & ~c_cz)) & (c_cz => (~a_cz & ~b_cz))).
fof(ve_mutex, axiom, (a_ve => (~b_ve & ~c_ve)) & (b_ve => (~a_ve & ~c_ve)) & (c_ve => (~a_ve & ~b_ve))).
fof(az_mutex, axiom, (a_az => (~b_az & ~c_az)) & (b_az => (~a_az & ~c_az)) & (c_az => (~a_az & ~b_az))).

% Fatos do enunciado
fof(fato1, axiom, a_cz).
fof(fato2, axiom, c_sa).
fof(fato3, axiom, ~b_ve & ~b_br).

% --- CONCLUSAO ---
% Arthur (Brasilia, Cinza), Bernardo (Parati, Azul), Cesar (Santana, Verde)
fof(objetivo_2, conjecture, a_br & a_cz & b_pa & b_az & c_sa & c_ve).