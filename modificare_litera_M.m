%modificare litera M cu F-Mill
p = [1 1 1.5 1.7 2.5 ; 0 1 0.5 1 2 ]; 
n = max(size(p));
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
t = 0:0.01:1; 
B0 = (1 - t).^3;
B1 = 3 * (1 - t).^2 .* t;
B2 = 3 * (1 - t) .* t.^2;
B3 = t.^3;
B = [B0; B1; B2; B3];

m = length(t);
x = zeros(2, m);
while nr <= ng
    plot(b(1, i:i+3), b(2, i:i+3), 'kx-');
    x = b(:, i:i+3) * B;
    plot(x(1, :), x(2, :), 'r', 'LineWidth', 2);
    nr = nr + 1;
    i = i + 3;
end

title("modificare litera M")
hold off;

