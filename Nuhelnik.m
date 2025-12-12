clc, clear, close all;

n = 8;
m = 6;

r = m / 2; 

hold on;
for i = 0 : n 
    theta = linspace(0,2*pi,n+1);
    
    x = r-i * sin(theta);
    y = r-i * cos(theta);
    
    if mod(i,2) == 0
        plot(x,y,'k:','LineWidth',5);
    else
        plot(x,y,'r-','LineWidth',2);
    end
    plot(x, y, 'bo', 'MarkerFaceColor', 'b');
end
axis equal;
hold off;