%% --- Données numériques du TP ---
fs = 1000;              % Fréquence d'échantillonnage [cite: 20]
t = 0:1/fs:1;           % Vecteur temps de 0 à 1s [cite: 21]
fc = 100;               % Fréquence de la porteuse [cite: 22]
Ax = 1;                 % Amplitude du signal modulant 
fx = 10;                % Fréquence du signal modulant [cite: 24]
m = 0.5;                % Indice de modulation [cite: 26]
K = 1/m;                % Valeur de K calculée (K = 2) [cite: 27]

%% --- Préparation du signal modulant x ---
% x(t) = Ax * cos(2 * pi * fx * t) [cite: 16, 25]
x = Ax * cos(2 * pi * fx * t);

%% --- 1.c) Génération du signal modulé ---
% Syntaxe : ammod(signal_modulant, frequence_porteuse, frequence_echantillonnage, phase, amplitude_porteuse)
sAM = ammod(x, fc, fs, 0, K);
%% --- 1.d) Tracé du signal modulé ---
% On crée une nouvelle fenêtre graphique
figure(1); 

% On trace le signal sAM en fonction du temps t
plot(t, sAM);

% Ajout des labels et du titre pour la clarté
title('Signal modulé en amplitude S_{AM}(t) pour m = 0.5');
xlabel('Temps (s)');
ylabel('Amplitude (V)');
grid on; % Ajoute un quadrillage pour mieux lire les valeurs

%% --- 1.e) Tracé de x + K et observation ---

% On maintient le tracé précédent pour superposer le nouveau
hold on; 

% On trace le signal x + K en rouge ('r') avec une ligne plus épaisse
plot(t, x + K, 'r', 'LineWidth', 2);

% On ajoute une légende pour distinguer les deux signaux
legend('Signal modulé S_{AM}(t)', 'Enveloppe x(t) + K');

% On rafraîchit le titre
title('Signal modulé S_{AM}(t) et son enveloppe x(t) + K');

hold off; % On relâche la figure
%% --- 1.f) Variation de la valeur de m ---
valeurs_m = [0.1, 0.5, 1, 1.5]; % Liste des valeurs demandées 

figure(2); % Nouvelle fenêtre pour les comparaisons

for i = 1:length(valeurs_m)
    m_test = valeurs_m(i);
    K_test = 1/m_test; % Calcul de K pour chaque m [cite: 27]
    
    % Génération du signal pour cette valeur de m
    sAM_test = ammod(x, fc, fs, 0, K_test); 
    
    % Tracé dans une grille 2x2
    subplot(2, 2, i);
    plot(t, sAM_test, 'b'); % Signal modulé
    hold on;
    plot(t, x + K_test, 'r', 'LineWidth', 1.5); % Enveloppe
    
    title(['m = ', num2str(m_test)]);
    xlabel('Temps (s)');
    ylabel('Amplitude');
    grid on;
    
    if i == 1
        legend('S_{AM}', 'x+K');
    end
end
%% --- 2.a) Spectre d'amplitude théorique ---

% Définition des fréquences des raies
f_theorique = [fc-fx, fc, fc+fx]; 

% Calcul des amplitudes théoriques (pour sAM = [K + x(t)]*cos(2*pi*fc*t))
% L'amplitude à fc est K/2, et aux raies latérales elle est Ax/4
amp_theorique = [Ax/4, K/2, Ax/4]; 

figure(3);
stem(f_theorique, amp_theorique, 'LineWidth', 2, 'MarkerFaceColor', 'red');

% Mise en forme du graphique
title('Spectre d''amplitude théorique du signal AM (S_{AM}(f))');
xlabel('Fréquence (Hz)');
ylabel('Amplitude');
axis([80 120 0 1.2]); % On centre sur la zone 100Hz
grid on;

% Annotation des raies pour la compréhension
text(fc-fx-2, Ax/4 + 0.1, 'f_c - f_x');
text(fc-2, K/2 + 0.1, 'f_c');
text(fc+fx-2, Ax/4 + 0.1, 'f_c + f_x');

%% --- 2.b) Tracé du spectre réel (FFT) ---

L = length(sAM);                % Longueur du signal
f = (0:L-1)*(fs/L);             % Vecteur des fréquences

% Calcul de la Transformée de Fourier et normalisation
S_AM_f = abs(fft(sAM)/L);

% On ne garde que la moitié du spectre (fréquences positives)
S_AM_f_half = S_AM_f(1:floor(L/2)+1);
f_half = f(1:floor(L/2)+1);

figure(4);
plot(f_half, S_AM_f_half, 'b', 'LineWidth', 1.5);
title('Spectre du signal modulé AM calculé par MATLAB');
xlabel('Fréquence (Hz)');
ylabel('Amplitude |S_{AM}(f)|');
grid on;

% Zoom sur la zone d'intérêt (autour de la porteuse fc = 100Hz)
axis([0 200 0 max(S_AM_f_half)*1.2]);
%% --- 2.c) Largeur de bande B ---

% Calcul automatique de la largeur de bande
B = 2 * fx; 

% Affichage du résultat dans la console
fprintf('La largeur de bande B occupée par le signal est de : %d Hz\n', B);

%% --- 2.d) Spectres pour différentes valeurs de m ---
valeurs_m = [0.1, 0.5, 1, 1.5];

figure(5); % Nouvelle fenêtre pour les spectres

for i = 1:length(valeurs_m)
    m_test = valeurs_m(i);
    K_test = 1/m_test;
    
    % Génération du signal
    sAM_test = ammod(x, fc, fs, 0, K_test);
    
    % Calcul du spectre (FFT)
    L_test = length(sAM_test);
    S_f_test = abs(fft(sAM_test)/L_test);
    S_f_half = S_f_test(1:floor(L_test/2)+1);
    f_axis = (0:floor(L_test/2))*(fs/L_test);
    
    % Affichage
    subplot(2, 2, i);
    stem(f_axis, S_f_half, 'Marker', 'none');
    title(['Spectre pour m = ', num2str(m_test)]);
    xlabel('Fréq (Hz)');
    ylabel('Amplitude');
    axis([80 120 0 1]); % Zoom autour de fc
    grid on;
end
%% --- 3.a) Génération du filtre passe-bas ---

% Définition de la fréquence de coupure normalisée (Wn)
% La formule donnée est : 2 * B / fs
Wn = 2 * B / fs; 

% Génération des coefficients du filtre de Butterworth d'ordre 5
% butter(ordre, frequence_de_coupure)
[num, den] = butter(5, Wn); 
x1 = amdemod(sAM, fc, fs, 0, K, num, den);

% (Optionnel) Visualisation de la réponse en fréquence du filtre
freqz(num, den, 512, fs);

%% --- 3.c) Tracé et comparaison des signaux ---

figure(6); % Nouvelle fenêtre graphique
plot(t, x, 'b', 'LineWidth', 2); % Signal modulant original en bleu
hold on;
plot(t, x1, 'r--', 'LineWidth', 1.5); % Signal démodulé en rouge pointillé
grid on;

% Mise en forme du graphique
title('Comparaison entre le signal modulant x et le signal démodulé x1');
xlabel('Temps (s)');
ylabel('Amplitude (V)');
legend('Signal original x', 'Signal démodulé x1');

%% --- PARTIE II : Modulation FM ---

% 1) Paramètres et Expression (Source 50)
kf = 1; % Sensibilité de fréquence donnée [cite: 50]

% 2) Détermination de l'excursion et de l'indice (Source 51)
% Delta_f = kf * max|x(t)|
delta_f = kf * Ax; % Excursion en fréquence [cite: 51]

% beta = Delta_f / fx
beta = delta_f / fx; % Indice de modulation [cite: 51]

% Affichage des calculs dans la console
disp(['Excursion en fréquence (Delta f) : ', num2str(delta_f), ' Hz']);
disp(['Indice de modulation FM (beta) : ', num2str(beta)]);

% 3) Génération du signal modulé FM (Source 52)
% On utilise la fonction fmmod de MATLAB [cite: 52]
sFM = fmmod(x, fc, fs, delta_f); 

% Visualisation du signal FM (Source 53)
figure(7);
plot(t, sFM);
title('Signal modulé en fréquence S_{FM}(t)');
xlabel('Temps (s)');
ylabel('Amplitude (V)');
grid on;

%% --- II.4) Spectre d'amplitude du signal FM et comparaison ---

% Calcul du spectre FM (FFT)
L_fm = length(sFM);
f_fm = (0:L_fm-1)*(fs/L_fm);
S_FM_f = abs(fft(sFM)/L_fm);

% On ne garde que les fréquences positives
S_FM_f_half = S_FM_f(1:floor(L_fm/2)+1);
f_fm_half = f_fm(1:floor(L_fm/2)+1);

% Calcul du spectre AM pour la comparaison (si non déjà fait)
S_AM_f = abs(fft(sAM)/length(sAM));
S_AM_f_half = S_AM_f(1:floor(length(sAM)/2)+1);

figure(8);
subplot(2,1,1);
plot(f_fm_half, S_FM_f_half, 'g', 'LineWidth', 1.5);
title('Spectre d''amplitude du signal FM (S_{FM\_f})');
xlabel('Fréquence (Hz)'); ylabel('Amplitude');
axis([80 120 0 0.6]); grid on;

subplot(2,1,2);
plot(f_fm_half, S_AM_f_half, 'b', 'LineWidth', 1.5);
title('Spectre d''amplitude du signal AM (S_{AM\_f})');
xlabel('Fréquence (Hz)'); ylabel('Amplitude');
axis([80 120 0 0.6]); grid on;

%% --- II.5) Démodulation du signal FM ---

% Utilisation de la fonction fmdemod
% Syntaxe : fmdemod(signal_modulé, fc, fs, excursion_frequence)
x2 = fmdemod(sFM, fc, fs, delta_f);

% Visualisation et comparaison
figure(9);
plot(t, x, 'b', 'LineWidth', 2); % Signal original
hold on;
plot(t, x2, 'g--', 'LineWidth', 1.5); % Signal démodulé FM
grid on;

title('Comparaison entre le signal original x et le signal démodulé FM x_2');
xlabel('Temps (s)');
ylabel('Amplitude (V)');
legend('Signal original x', 'Signal démodulé x_2');

%% --- 6) Comparaison finale : Original vs Démodulé AM vs Démodulé FM ---

figure(11);
plot(t, x, 'k', 'LineWidth', 2.5); % Signal original en noir et épais
hold on;
plot(t, x1, 'r--', 'LineWidth', 1.5); % Démodulé AM en rouge pointillé
plot(t, x2, 'g:', 'LineWidth', 1.5);  % Démodulé FM en vert pointillé

% Ajustements cosmétiques
grid on;
title('Comparaison des performances de démodulation');
xlabel('Temps (s)');
ylabel('Amplitude (V)');
legend('Original (x)', 'Démodulé AM (x_1)', 'Démodulé FM (x_2)');

% Zoom pour mieux voir les détails sur 2 périodes
xlim([0 0.2]); 
hold off;

%% --- PARTIE III : Comparaison Finale des Signaux ---

% Vérification : on s'assure que les variables existent
if exist('x1','var') && exist('x2','var')
    
    figure('Name', 'Comparaison des Démodulations', 'NumberTitle', 'off');
    
    % Tracé des trois signaux
    plot(t, x, 'k', 'LineWidth', 2);      % Original en noir (épais)
    hold on;
    plot(t, x1, 'r--', 'LineWidth', 1.5); % AM en rouge (pointillé)
    plot(t, x2, 'g:', 'LineWidth', 1.5);  % FM en vert (pointillé fin)
    
    % Configuration du graphique
    grid on;
    title('Comparaison : Original vs Démodulé AM vs Démodulé FM');
    xlabel('Temps (s)');
    ylabel('Amplitude (V)');
    legend('Signal Original (x)', 'Démodulé AM (x1)', 'Démodulé FM (x2)');
    
    % Zoom sur les 2 premières périodes (0 à 0.2s) pour voir les détails
    xlim([0 0.2]); 
    ylim([-1.5 1.5]);
    
    hold off;
else
    disp('Erreur : Les variables x1 ou x2 ne sont pas encore définies dans votre espace de travail.');
end