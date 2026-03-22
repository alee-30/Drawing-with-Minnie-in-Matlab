function []= Urechi()
hold on

%urechea dreapta (Casteljau de grad 4)
b=[177 222.5 89.7 49.6 120 ; 202 307.4 322.7 237.4 184.8];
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
fill(f(1,:),f(2,:),'k')
hold off

%urechea stanga (Casteljau de grad 4)
b=[90 54 -80 19 90; 140 205 160 -7 80];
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
fill(f(1,:),f(2,:),'k')

title("Urechi Minni")
hold off
