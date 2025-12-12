clc, clear, close all;

h = 6;
n = 6;

theta = linspace(0,2*pi,h+1);

hold on;

for i = 1:h
    x = i*cos(theta);
    y = i*sin(theta);
    
    plot(x(1:h),y(1:h))
    
end
x=0;
y=0;
for j=0:h
    if x>0
        plot([j,x],[0,y])
    end
    x = j*cos(theta(h));
    y = j*sin(theta(h));
end



axis equal;
hold off;