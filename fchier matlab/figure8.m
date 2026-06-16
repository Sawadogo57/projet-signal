% Paramètres
m_values = [0.1, 0.5, 1, 1.5];
fs = 1000;
fc = 100;
fx = 10;
t = 0:1/fs:1;
x = cos(2*pi*fx*t);

figure;
for i = 1:length(m_values)
    m = m_values(i);
    K = 1/m;
    
    % Génération du signal
    S_AM = ammod(x, fc, fs, 0, K);
    
    % Calcul du spectre
    N = length(S_AM);
    f = (0:N-1)*(fs/N);
    S_AM_f = abs(fft(S_AM))/N;
    
    % Tracé
    subplot(2, 2, i);
    plot(f(1:N/2), S_AM_f(1:N/2));
    title(['Spectre pour m = ', num2str(m)]);
    xlabel('Fréq (Hz)');
    ylabel('Amplitude');
    grid on;
    axis([80 120 0 1.2]); % Zoom sur la porteuse et les bandes latérales
end