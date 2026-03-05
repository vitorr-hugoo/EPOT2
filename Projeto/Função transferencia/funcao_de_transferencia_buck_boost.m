clear; close all; clc;
pkg load control;


Vin = 12;
L = 2.2e-3;
C = 100e-6;
R = 20;
D = 0.5;


%BUCK
Aon  = [0, -1/L; 1/C, -1/(R*C)];
Bon  = [1/L; 0];
Aoff = [0, -1/L; 1/C, -1/(R*C)];
Boff = [0; 0];


Amed = Aon*D + Aoff*(1-D);
Bmed = Bon*D + Boff*(1-D);

Xmed = -inv(Amed)*Bmed*Vin;
Bd   = (Aon - Aoff)*Xmed + (Bon - Boff)*Vin;

Cmat = [0 1];
Dmat = 0;

sys = ss(Amed, Bd);
G_s = tf(sys);

Gv_s = G_s(2, 1)

polos = pole(Gv_s)

zeropi = real(polos(1))

KPI = 0.005;

PI = zpk(zeropi, 0, KPI)

MA = PI*Gv_s;

MF = feedback(MA, 1);

step(Gv_s)

figure;
step(MF, 0.6);

figure
rlocus(Gv_s)

figure
rlocus(MA)

%boost

Aon  = [0, 0; 0, -1/(R*C)];
Bon  = [1/L; 0];
Aoff = [0, -1/L; 1/C, -1/(R*C)];
Boff = [1/L; 0];


Amed = Aon*D + Aoff*(1-D);
Bmed = Bon*D + Boff*(1-D);

Xmed = -inv(Amed)*Bmed*Vin;
Bd   = (Aon - Aoff)*Xmed + (Bon - Boff)*Vin;

Cmat = [0 1];
Dmat = 0;

sys = ss(Amed, Bd);
G_s = tf(sys);

Gv_s = G_s(2, 1)

polos = pole(Gv_s)

zeropi = real(polos(1))

KPI = 0.005;

PI = zpk(zeropi, 0, KPI)

MA = PI*Gv_s;

MF = feedback(MA, 1);

step(Gv_s)

figure;
step(MF, 0.2);

figure
rlocus(Gv_s)

figure
rlocus(MA)




