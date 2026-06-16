% Paramètres du signal (selon le document I)
Ax = 1;              % Amplitude du signal modulant (1V)
fx = 10;             % Fréquence du signal modulant (10 Hz)
fc = 100;            % Fréquence de la porteuse (100 Hz)

% Paramètres d'échantillonnage
% Pour bien visualiser un signal à 100Hz, il faut fs >> 2*fc
fs = 1000;           % Fréquence d'échantillonnage (1000 Hz)
t = 0 : 1/fs : 0.5;  % Vecteur temps de 0 à 0.5 seconde

% 1) Génération du signal modulant x
x = Ax * cos(2 * pi * fx * t);

% Visualisation (Optionnel mais recommandé)
plot(t, x);
title('Signal modulant x(t)');
xlabel('Temps (s)');
ylabel('Amplitude (V)');
grid on;
% Paramètre de modulation
freqdev = 50; % Déviation en fréquence (valeur exemple, à ajuster selon l'exercice 4)

% 2) Génération du signal modulé FM : s_FM
% Syntaxe : fmmod(signal_modulant, frequence_porteuse, frequence_echantillonnage, deviation)
s_FM = fmmod(x, fc, fs, freqdev);

% Affichage pour vérification
disp('Signal s_FM généré avec succès.');

% 3) Tracer l'allure du signal modulé s_FM
figure; 
plot(t, s_FM, 'LineWidth', 1);

% Titre et étiquettes
title(['Signal modulé FM (s_{FM}) - Déviation : ', num2str(freqdev), ' Hz']);
xlabel('Temps (s)');
ylabel('Amplitude (V)');

% Grille pour faciliter la lecture
grid on;

% Zoom sur une portion pour mieux voir les oscillations
xlim([0 0.2]); 
ylim([-1.2 1.2]);


deviations = [1, 10, 50, 100]; % Valeurs demandées
figure('Name', 'Variation de la déviation en fréquence');

for i = 1:length(deviations)
    df = deviations(i);
    beta = df / fx; % Calcul de l'indice de modulation
    
    % Génération du signal avec la déviation actuelle
    s_FM_var = fmmod(x, fc, fs, df);
    
    % Affichage dans des sous-graphiques
    subplot(4, 1, i);
    plot(t, s_FM_var);
    title(['Déviation \Delta f = ', num2str(df), ' Hz | \beta = ', num2str(beta)]);
    xlim([0 0.2]); % Zoom pour voir les oscillations
    ylabel('Amp (V)');
    grid on;
end
xlabel('Temps (s)');

%question 5
% Calcul de la FFT
L = length(s_FM);             % Longueur du signal
NFFT = 2^nextpow2(L);         % Puissance de 2 pour optimiser la FFT
S_FM_f = fft(s_FM, NFFT)/L;   % Calcul de la FFT normalisée
f = fs/2 * linspace(0, 1, NFFT/2+1); % Vecteur fréquences (moitié positive)

% 5) Tracer le spectre d'amplitude
figure;
plot(f, 2*abs(S_FM_f(1:NFFT/2+1)), 'LineWidth', 1.5);
title(['Spectre d''amplitude du signal FM (\Delta f = ', num2str(df), ' Hz)']);
xlabel('Fréquence (Hz)');
ylabel('|S_{FM}(f)|');
grid on;

% Zoom autour de la porteuse (fc = 100Hz) pour mieux voir les raies
xlim([0 250]);


%la variation


deviations = [1, 10, 50, 100];
figure('Name', 'Spectres FM selon la déviation');

for i = 1:length(deviations)
    df = deviations(i);
    
    % Génération du signal
    s_temp = fmmod(x, fc, fs, df);
    
    % Calcul du spectre (FFT)
    L = length(s_temp);
    NFFT = 2^nextpow2(L);
    S_f = fft(s_temp, NFFT)/L;
    f = fs/2 * linspace(0, 1, NFFT/2+1);
    
    % Affichage
    subplot(2, 2, i);
    plot(f, 2*abs(S_f(1:NFFT/2+1)));
    title(['\Delta f = ', num2str(df), ' Hz (\beta = ', num2str(df/fx), ')']);
    xlabel('Fréq (Hz)');
    ylabel('Amplitude');
    grid on;
    xlim([fc-df-30 fc+df+30]); % Zoom dynamique autour de la porteuse
end

% 6) Calcul du signal démodulé x2
% On utilise la dernière valeur de déviation définie (par exemple df = 50 ou 100)
% Syntaxe : fmdemod(signal_modulé, frequence_porteuse, frequence_echantillonnage, deviation)
x2 = fmdemod(s_FM, fc, fs, freqdev);

% Affichage du succès dans la console
disp('Le signal démodulé x2 a été calculé.');
  
%  Question 7 

figure;
plot(t, x, 'b', 'LineWidth', 2); % Signal original en bleu
hold on;
plot(t, x2, 'r--', 'LineWidth', 1.5); % Signal démodulé en rouge pointillé
hold off;

title('Comparaison entre le signal modulant x et le signal démodulé x2');
xlabel('Temps (s)');
ylabel('Amplitude (V)');
legend('Signal original x', 'Signal démodulé x2');
grid on;

% Zoom pour observer la superposition
xlim([0 0.5]);

%  Question 8

% Définition de la nouvelle fréquence de l'oscillateur de réception
fr = fc + 1; % f_r = 100 + 1 = 101 Hz

% Démodulation avec la fréquence décalée fr
x2_decale = fmdemod(s_FM, fr, fs, freqdev);

% Affichage de la comparaison
figure;
plot(t, x, 'b', 'LineWidth', 2); hold on;
plot(t, x2_decale, 'r--', 'LineWidth', 1.5);
title(['Démodulation avec décalage de fréquence (fr = ', num2str(fr), ' Hz)']);
xlabel('Temps (s)');
ylabel('Amplitude (V)');
legend('Original x', 'Démodulé x2 (décalé)');
grid on;


SNR = 20; % Rapport Signal/Bruit en dB (on commence avec un signal clair)

% Ajout du bruit au signal s_FM généré précédemment
% La fonction awgn ajoute du bruit blanc gaussien au signal
s_FM_bruite = awgn(s_FM, SNR, 'measured');

% Visualisation du signal bruité
figure;
subplot(2,1,1);
plot(t, s_FM);
title('Signal FM pur');
xlim([0 0.05]); grid on;

subplot(2,1,2);
plot(t, s_FM_bruite);
title(['Signal FM bruité (SNR = ', num2str(SNR), ' dB)']);
xlim([0 0.05]); grid on;
xlabel('Temps (s)');


% 2) Démodulation du signal FM bruité
% On utilise les paramètres d'origine (fc, fs, freqdev)
x2_bruite = fmdemod(s_FM_bruite, fc, fs, freqdev);

% Affichage et comparaison
figure;
plot(t, x, 'b', 'LineWidth', 1.5); hold on;
plot(t, x2_bruite, 'r'); 
title(['Démodulation FM avec bruit (SNR = ', num2str(SNR), ' dB)']);
xlabel('Temps (s)');
ylabel('Amplitude (V)');
legend('Signal original x', 'Signal démodulé bruité x2');
grid on;


snr_tests = [20, 10, 5, 2]; % Différentes valeurs de SNR à tester
figure('Name', 'Recherche du seuil de démodulation');

for i = 1:length(snr_tests)
    current_snr = snr_tests(i);
    
    % Ajout du bruit et démodulation
    s_bruit = awgn(s_FM, current_snr, 'measured');
    x_recup = fmdemod(s_bruit, fc, fs, freqdev);
    
    % Affichage
    subplot(2, 2, i);
    plot(t, x_recup);
    title(['SNR = ', num2str(current_snr), ' dB']);
    ylim([-2 2]); grid on;
end