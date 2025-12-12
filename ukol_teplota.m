clc; clear;

% Načtení dat
load('weather.mat');

% Najdi indexy města 'San Diego'
idx = strcmp(weather.City, 'San Diego');

% Získej odpovídající data
xData = weather.Date(idx);
yData = weather.Temperature(idx);

% Převod z °F na °C
yData = (yData - 32) * 5/9;

% Výpočet průměrné teploty
avgTemp = mean(yData);

% Vykreslení grafu
figure;
hold on;
grid on;

% Vyšší než průměrná teplota - červené plus
plot(xData(yData > avgTemp), yData(yData > avgTemp), 'r+');

% Nižší než průměrná teplota - modré hvězdičky
plot(xData(yData <= avgTemp), yData(yData <= avgTemp), 'b*');

% Průměrná teplota jako čára
yline(avgTemp, 'g', 'LineWidth', 1.5);

% Popisky os a název
xlabel('Date');
ylabel('Temperature [°C]');
title('Average Temperature in San Diego');
legend('Above average', 'Below average', 'Average line', 'Location', 'best');

hold off;
