%reprezentare litera i

hold on;
xlim([100 250]);
ylim([90 220]);

% trunchiul literei i cu CB de grad 3
b = [210 210 210 210; 100 130 160 190]; 
t = 0:0.01:1;
B0 = (1 - t).^3;
B1 = 3 * (1 - t).^2 .* t;
B2 = 3 * (1 - t) .* t.^2;
B3 = t.^3;
B = [B0; B1; B2; B3];
f = b * B;
plot(f(1,:), f(2,:), 'm', "LineWidth",2);
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')

% punctul de pe i desenat ca un cerc
r = 4;                      
theta = linspace(0, 2*pi, 100);
xc = 210; yc = 200; % centru punctului
xcerc = xc + r * cos(theta);
ycerc = yc + r * sin(theta);
fill(xcerc, ycerc, 'm');

title("Litera i")
hold off