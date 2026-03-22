function []= Fata()

hold on 
%frunte(Casteljau grad 3)
b=[225.6 215.3 208 209.8; 169.2 174.3 160 151.5];
t=0:0.01:1;
B0=(1-t).^3;
B1=3*(1-t).^2.*t;
B2=3*(1-t).*(t.^2);
B3=t.^3;
B=[B0;B1;B2;B3];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
hold off

b=[209.8 200.2 126 162.7; 151.5 202.4 182.4 103.2];
t=0:0.01:1;
B0=(1-t).^3;
B1=3*(1-t).^2.*t;
B2=3*(1-t).*(t.^2);
B3=t.^3;
B=[B0;B1;B2;B3];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
hold off

b=[162.7 130 67.6 120.3; 103.2 160 94.5 43.8];
t=0:0.01:1;
B0=(1-t).^3;
B1=3*(1-t).^2.*t;
B2=3*(1-t).*(t.^2);
B3=t.^3;
B=[B0;B1;B2;B3];
f=b*B; 

hold on
plot(f(1,:),f(2,:),'k')
hold off

%bot (Casteljau grad 4)
b=[142.81 210 324.3 266.7 213.6; 91.6 -40 60.6 172 88.6];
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
hold off

title("Fata Minni")
hold off