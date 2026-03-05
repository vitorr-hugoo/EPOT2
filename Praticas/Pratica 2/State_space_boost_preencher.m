%% Programa para obten��o da Fun��o de Transfer�ncia (FT) do conversor CC-CC Boost
pkg load symbolic % Carrega o pacote de opera��es literais (simb�licas)

close all   % Fecha todas as janelas abertas
clear all   % Limpa todas as vari�veis
clc         % Limpa a tela do workspace

%% Declara��o das vari�veis SIMB�LICAS do problema
syms C L R iL Vc Vpv D s

%% Modelagem em Espa�os de Estados M�dio do conversor
% D=0,4 ; Il=8,33; Lb=5,76 mH; Cb =
% Vetor de Estados
x = [iL ; Vc];

% Vetor de Entrada
u = [Vpv];

% Matriz de estado 1
A1 = []

% Matriz de entrada 1
B1 = []

% Matriz de estado 2
A2 = []

% Matriz de entrada 2
B2 = []

% Matriz identidade
I = [1 0; 0 1];

%% Obten��o do modelo m�dio das matrizes obtidas

% Matriz de Estado m�dia
A_med = simplify(A1*D + A2*(1-D));

% Matriz de Entrada m�dia
B_med = simplify(B1*D + B2*(1-D));


%% Extra��o da fun��o de transfer�ncia: Modelo para pequenos sinais

% Vetor de entrada
U = [Vpv];

% Vetor de estados
X = simplify(((-A_med)^(-1))*B_med*U);

% Aplica��o do modelo de pequenos sinais
Gxd = simplify(((s*I - A_med)^(-1))*((A1 - A2)*X + (B1 - B2)*U));

% Extra��o da fun��o de transfer�ncia desejada
Gvc_d = (Gxd(2, 1));

% Mostrar no workspace a fun��o obtida de forma "amig�vel"
pretty(Gvc_d)