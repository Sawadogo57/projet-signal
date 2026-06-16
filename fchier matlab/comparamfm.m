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

%% Signal modulé AM
AMs = ammod(x, fc, fs);

%% Signal modulé FM
FMs = fmmod(x, fc, fs, kf);

%% FFT AM
N = length(AMs);
Y_AM = abs(fft(AMs))/N;

%% FFT FM
Y_FM = abs(fft(FMs))/N;

%% Axe fréquentiel
f = (0:N-1)*(fs/N);

%% Tracé comparatif
figure;
plot(f, Y_AM, 'b', 'LineWidth', 1.5); hold on;
plot(f, Y_FM, 'r', 'LineWidth', 1.2);
xlim([0 300]);
xlabel('Fréquence (Hz)');
ylabel('Amplitude');
title('Comparaison des spectres AM et FM');
legend('Spectre AM', 'Spectre FM');
grid on;
