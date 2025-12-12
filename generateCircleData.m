function [x, y, z] = generateCircleData(D, N)
    % Generuje data pro kruh o průměru D se sinusovým profilem na ose Z

    r = D / 2;           % poloměr kruhu
    theta = linspace(0, 2*pi, 200);  % úhel pro kruh

    % Souřadnice kruhu
    x = r * cos(theta);
    y = r * sin(theta);

    % Sinusový průběh na ose Z s N periodami
    z = sin(N * theta);
end
