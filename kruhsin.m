clc;
clear;
close all;

% Parametry (lze měnit)
D = 10;   % průměr kruhu
N = 10;   % počet period sinusovky

% Vytvoření dat
r = D / 2;           % poloměr kruhu
    theta = linspace(0, 2*pi, 200);  % úhel pro kruh

    % Souřadnice kruhu
    x =r* cos(theta);
    y =r* sin(theta);

    % Sinusový průběh na ose Z s N periodami
    z = sin(N * theta);

% Rozlišení hodnot podle kladnosti/zápornosti Z
pos_idx = z >= 0;
neg_idx = z < 0;

% Vykreslení
figure;
hold on;
plot3(x(pos_idx), y(pos_idx), z(pos_idx), 'k*');       % kladné hodnoty černě
plot3(x(neg_idx), y(neg_idx), z(neg_idx), 'r.', 'MarkerSize', 10);  % záporné hodnoty červeně
hold off;

xlabel('X');
ylabel('Y');
zlabel('Z');
grid on;
axis equal;
title(sprintf('3D kruh se sinusovým profilem (D = %d, N = %d)', D, N));
