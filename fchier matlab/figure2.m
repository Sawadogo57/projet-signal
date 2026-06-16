fs = 1000;
t = 0:1/fs:1;
fc = 100;
Ax = 1;
fx = 10;

x = Ax*cos(2*pi*fx*t);

m = 0.5;
K = 1/m;

AMs = ammod(x, fc, fs);

figure;
plot(t, AMs);
xlabel('Temps (s)');
ylabel('Amplitude');
title('Signal modulé en amplitude (AM)');
grid on;
