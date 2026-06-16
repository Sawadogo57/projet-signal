clc;
clear;
close all;

%% Données du TP
fs = 1000;
t  = 0:1/fs:1;
fc = 100;
fx = 10;
Ax = 1;
m  = 0.5;

%% Signal modulant
x = Ax*cos(2*pi*fx*t);

%% Signal modulé AM
AMs = ammod(x, fc, fs);

%% Filtre passe-bas
B = 2*fx;                     % largeur de bande AM
[num, den] = butter(5, 2*B/fs);

%% Démodulation AM (CORRECTE)
x1 = amdemod(AMs, fc, fs, 0, 1, num, den);

%% Tracé du signal démodulé
figure;
plot(t, x1);
xlabel('Temps (s)');
ylabel('Amplitude');
title('Signal démodulé AM x_1');
grid on;
