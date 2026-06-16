clc;
clear;
close all;

%% Données du TP
fs = 1000;
t  = 0:1/fs:1;
fc = 100;
fr = fc + 1;        % fréquence du récepteur (désynchronisée)
fx = 10;
Ax = 1;
m  = 0.5;
kf = 1;

%% Signal modulant
x = Ax*cos(2*pi*fx*t);

%% ================= AM =================
AMs = ammod(x, fc, fs);

B = 2*fx;
[num, den] = butter(5, 2*B/fs);

% Démodulation AM avec mauvaise fréquence
x1 = amdemod(AMs, fr, fs, 0, 1, num, den);

%% ================= FM =================
FMs = fmmod(x, fc, fs, kf);

% Démodulation FM avec mauvaise fréquence
x2 = fmdemod(FMs, fr, fs, kf);

%% ================= Comparaison =================
figure;
plot(t, x,  'k',  'LineWidth', 2); hold on;
plot(t, x1, 'b--','LineWidth', 1.5);
plot(t, x2, 'r:','LineWidth', 1.5);
xlabel('Temps (s)');
ylabel('Amplitude');
title('Démodulation avec erreur de synchronisation (f_r = f_c + 1 Hz)');
legend('Signal modulant x(t)', ...
       'Signal démodulé AM désynchronisé x_1(t)', ...
       'Signal démodulé FM désynchronisé x_2(t)');
grid on;
