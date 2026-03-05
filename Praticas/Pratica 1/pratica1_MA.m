%% Programa para an�lise de resposta do conversor CC-CC Buck em malha fechada

pkg load control % Carrega o pacote de controle

close all % Fecha todas as janelas abertas
clear all % Limpa todas as vari�veis
clc       % Limpa a tela do workspace

C = PREENCHER; % Defini??o do valor da capacit?ncia
R = PREENCHER;     % Defini??o do valor da carga
Vin = PREENCHER;  % Defini??o da tens?o de entrada
L = PREENCHER;   % Defini??o do valor de indut?ncia

s = tf('s') % �s� passa a designar a vari�vel da fun��o de transfer�ncia

% Fun��o de transfer�ncia do conversor obtida via modelagem em espa�o de estados m�dio
Gvc_d = PRENCHER % Fun??o de transfer?ncia do conversor obtida via modelagem em espa?o de estados m?dio

%pole(Gvc_d)     % Apresenta os polos da fun��o Gvc_d

% Compensador Proporcional Integral
Polo_na_origem = 1/s;  % Elimina o erro de regime permanente
Ganho = PREENCHER;           % Define a velocidade da resposta

PI = (Ganho)*(Polo_na_origem);

% Obten��o da fun��o de transfer�ncia em malha aberta
G_malha_aberta = PI*Gvc_d;

% Obten��o da fun��o de transfer�ncia em malha fechada
G_malha_fechada = (PI*Gvc_d)/(1 + (PI*Gvc_d));

figure 1
bode(G_malha_aberta)     % Apresenta os diagramas de Bode da fun��o Gvc_d
margin(G_malha_aberta)

figure 2
step(G_malha_fechada, 60e-3)  % Apresenta a resposta no dom�nio do tempo em malha fechada