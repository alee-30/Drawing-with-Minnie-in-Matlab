%reprezentare litera N cu F-Mill
p = [1 1 1.01 1.02  ; 0 1 0 1 ]; 
n = size(p, 2);
l = zeros(2, n-2);
for j = 1:(n-2)
    l(:, j) = p(:, j+2) - p(:, j);
end

ultim = 3 * (n - 1) + 1;
b = ones(2, ultim);
b(:, 1) = p(:, 1);
b(:, 2) = (p(:, 1) + p(:, 2)) / 2;
b(:, 3) = p(:, 2) - (1/6) * l(:, 1);

for k = 1:(n-3)
    b(:, 3*k+1) = p(:, k+1);
    b(:, 3*k+2) = p(:, k+1) + (1/6) * l(:, k);
    b(:, 3*k+3) = p(:, k+2) - (1/6) * l(:, k+1);
end

b(:, 3*(n-2)+1) = p(:, n-1);
b(:, 3*(n-2)+2) = p(:, n-1) + (1/6) * l(:, n-2);
b(:, 3*(n-2)+3) = (p(:, n-1) + p(:, n)) / 2;
b(:, ultim) = p(:, n);

i = 1;
nr = 1;
ng = floor(ultim / 4) + 1;
hold on;
while nr <= ng
    plot(b(1, i:i+3), b(2, i:i+3), 'kx-');
    nr = nr + 1;
    i = i + 3;
end

t = 0:0.001:1; 
B0 = (1 - t).^3;
B1 = 3 * (1 - t).^2 .* t;
B2 = 3 * (1 - t) .* t.^2;
B3 = t.^3;
B = [B0; B1; B2; B3];

m = length(t);
x = zeros(2, m);
i = 1;
nr = 1;
while nr <= ng
    x = b(:, i:i+3) * B;
    plot(x(1, :), x(2, :), 'b', 'LineWidth', 2);
    nr = nr + 1;
    i = i + 3;
end

title("Litera N cu F-Mill")
hold off;


%reprezentare N cu interpB spline cubica de clasa G1
figure 
hold on

p=ginput(8);  
p=p';  
b(:,1)=p(:,1);  
b(:,2)=p(:,2); 
b(:,3)=p(:,3);  
b(:,4)=(p(:,3)+p(:,4))/2;  
b(:,5)=p(:,4);  
b(:,6)=p(:,5);  
b(:,7)=(p(:,5)+p(:,6))/2;  
b(:,8)=p(:,6);  

t=0:0.001:1;
B0=(1-t).^3; 
B1=3.*(1-t).^2.*t; 
B2=3.*(1-t).*t.^2;  
B3=t.^3; 
%pol bernstein in camp de vect 
B=[B0;B1;B2;B3]; 

i=1; 
nr=1; 
while nr<=3 
    plot(b(1,i:i+3), b(2,i:i+3),'kx-'); 
    hold on;
    x=b(:,i:i+3)*B;  
    plot(x(1,:),x(2,:),'r');  
    nr=nr+1; 
    i=i+3; 
end 

title("Litera N cu interpolare Bezier spline cubica de clasa G1")
hold off