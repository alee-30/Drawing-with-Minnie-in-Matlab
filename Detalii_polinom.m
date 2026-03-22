function []= Detalii_polinom()

hold on 

%gura (CB grad 4)
b=[154.1 171.6 147 195 210.6; 72.3 47 0 19 34];
t=0:0.01:1;
B0=(1-t).^4;
B1=4*(1-t).^3.*t;
B2=6*(1-t).^2.*t.^2;
B3=4*(1-t).*t.^3;
B4=t.^4;
B=[B0;B1;B2;B3;B4];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
fill(f(1,:),f(2,:),'r')
hold off


%barba (CB grad 4)
b=[150 161.5 159 202.8 214.3; 40 24.4 -2.5 10 32];
t=0:0.01:1;
B0=(1-t).^4;
B1=4*(1-t).^3.*t;
B2=6*(1-t).^2.*t.^2;
B3=4*(1-t).*t.^3;
B4=t.^4;
B=[B0;B1;B2;B3;B4];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
hold off


%detaliu gura (Casteljau grad 2)
b=[136 140 153.8; 82.3 95 93.5];
t=0:0.01:1;
B0=(1-t).^2;
B1=2*(1-t).*t;
B2=t.^2;
B=[B0;B1;B2];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')

t=1/2;
b1=zeros(2,2); 
b2=zeros(2,1);
for i=1:2
b1(:,i)=b(:,i)*(1-t)+b(:,i+1)*t;
end
for i=1:1
b2(:,i)=b1(:,i)*(1-t)+b1(:,i+1)*t;
end
plot(b1(1,:),b1(2,:),'g*');
plot(b1(1,:),b1(2,:),'g-');
plot(b2(1,:),b2(2,:),'k*');
plot(b2(1,:),b2(2,:),'k-');

hold off


%spranceana (CB grad 2)
b=[177 181.4 194; 157.7 172.5 165.3];
t=0:0.01:1;
B0=(1-t).^2;
B1=2*(1-t).*t;
B2=t.^2;
B=[B0;B1;B2];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
hold off

b=[215.2 223.2 228.4; 161.8 170 158.6];
t=0:0.01:1;
B0=(1-t).^2;
B1=2*(1-t).*t;
B2=t.^2;
B=[B0;B1;B2];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
hold off


%pupila stanga prima jumatate (CB grad 3)
b=[206.8 203 192.9 184.6; 111.7 97.2 88.8 109.4];
t=0:0.01:1;
B0=(1-t).^3;
B1=3*(1-t).^2.*t;
B2=3*(1-t).*(t.^2);
B3=t.^3;
B=[B0;B1;B2;B3];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
fill(f(1,:),f(2,:),'k')
hold off

%a doua jumatate
b=[206.8 206.3 187 184.6; 111.7 124 134 109.4];
t=0:0.01:1;
B0=(1-t).^3;
B1=3*(1-t).^2.*t;
B2=3*(1-t).*(t.^2);
B3=t.^3;
B=[B0;B1;B2;B3];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
fill(f(1,:),f(2,:),'k')
hold off


%pupila dreapta prima jumatate
b=[234.1 231.7 223.7 218.5; 115.8 104.7 103.1 114.9];
t=0:0.01:1;
B0=(1-t).^3;
B1=3*(1-t).^2.*t;
B2=3*(1-t).*(t.^2);
B3=t.^3;
B=[B0;B1;B2;B3];
f=b*B; 
hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
fill(f(1,:),f(2,:),'k')
hold off

%a doua jumatate
b=[234.1 234 219.1 218.5; 115.8 130 131.6 114.9];
t=0:0.01:1;
B0=(1-t).^3;
B1=3*(1-t).^2.*t;
B2=3*(1-t).*(t.^2);
B3=t.^3;
B=[B0;B1;B2;B3];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
fill(f(1,:),f(2,:),'k')
hold off


%gene stanga (CB grad 2)
b=[180.5 172 171; 140 140.7 150.3];
t=0:0.01:1;
B0=(1-t).^2;
B1=2*(1-t).*t;
B2=t.^2;
B=[B0;B1;B2];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
hold off

b=[181 176 174.7; 141.8 143.7 151.1];
t=0:0.01:1;
B0=(1-t).^2;
B1=2*(1-t).*t;
B2=t.^2;
B=[B0;B1;B2];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
hold off

b=[181.3 178.5 177.8; 143.5 145.8 150.6];
t=0:0.01:1;
B0=(1-t).^2;
B1=2*(1-t).*t;
B2=t.^2;
B=[B0;B1;B2];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
hold off


%gene dreapta(CB grad 2)
b=[232.5 237.5 234.3; 141.1 144.9 151];
t=0:0.01:1;
B0=(1-t).^2;
B1=2*(1-t).*t;
B2=t.^2;
B=[B0;B1;B2];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
hold off

b=[231.6 234 234.4; 143.2 146 149.3];
t=0:0.01:1;
B0=(1-t).^2;
B1=2*(1-t).*t;
B2=t.^2;
B=[B0;B1;B2];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
hold off

b=[230.7 232.2 231.7; 145.2 147 149.3];
t=0:0.01:1;
B0=(1-t).^2;
B1=2*(1-t).*t;
B2=t.^2;
B=[B0;B1;B2];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
hold off


%fundita (CB grad 3)
b=[141.4 132 114 123; 202 222.5 209 193.4];
t=0:0.01:1;
B0=(1-t).^3;
B1=3*(1-t).^2.*t;
B2=3*(1-t).*(t.^2);
B3=t.^3;
B=[B0;B1;B2;B3];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
fill(f(1,:),f(2,:),'r')
hold off

b=[141.4 148.4 131.5 123; 202 186.2 176.6 193.4];
t=0:0.01:1;
B0=(1-t).^3;
B1=3*(1-t).^2.*t;
B2=3*(1-t).*(t.^2);
B3=t.^3;
B=[B0;B1;B2;B3];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
fill(f(1,:),f(2,:),'r')
hold off

b=[121.3 86 25 82.3; 197 253.88 225 185.8];
t=0:0.01:1;
B0=(1-t).^3;
B1=3*(1-t).^2.*t;
B2=3*(1-t).*(t.^2);
B3=t.^3;
B=[B0;B1;B2;B3];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
fill(f(1,:),f(2,:),'r')
hold off

b=[121.3 146.2 63.2 82.3; 197 153.2 136.2 185.8];
t=0:0.01:1;
B0=(1-t).^3;
B1=3*(1-t).^2.*t;
B2=3*(1-t).*(t.^2);
B3=t.^3;
B=[B0;B1;B2;B3];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
fill(f(1,:),f(2,:),'r')
hold off

b=[139.3 142.5 218.7 178.6; 205.8 170.9 187 221];
t=0:0.01:1;
B0=(1-t).^3;
B1=3*(1-t).^2.*t;
B2=3*(1-t).*(t.^2);
B3=t.^3;
B=[B0;B1;B2;B3];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
fill(f(1,:),f(2,:),'r')
hold off

b=[139.3 116.2 181.3 178.6; 205.8 259 312 221];
t=0:0.01:1;
B0=(1-t).^3;
B1=3*(1-t).^2.*t;
B2=3*(1-t).*(t.^2);
B3=t.^3;
B=[B0;B1;B2;B3];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
fill(f(1,:),f(2,:),'r')
hold off

title("Detalii")
hold off