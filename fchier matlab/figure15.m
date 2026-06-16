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
kf = 1;

%% Signal modulant
x = Ax*cos(2*pi*fx*t);

%% ----- AM -----
AMs = ammod(x, fc, fs);

B = 2*fx;
[num, den] = butter(5, 2*B/fs);
x1 = amdemod(AMs, fc, fs, 0, 1, num, den);

%% ----- FM -----
FMs = fmmod(x, fc, fs, kf);
x2 = fmdemod(FMs, fc, fs, kf);

%% Comparaison sur la même figure
figure;
plot(t, x,  'k',  'LineWidth', 2); hold on;
plot(t, x1, 'b--','LineWidth', 1.5);
plot(t, x2, 'r:','LineWidth', 1.5);
xlabel('Temps (s)');
ylabel('Amplitude');
title('Comparaison des signaux : x, x_1 (AM) et x_2 (FM)');
legend('Signal modulant x(t)', 'Signal démodulé AM x_1(t)', 'Signal démodulé FM x_2(t)');
grid on;
