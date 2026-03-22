function []= Cap_polinom()

hold on 
%CB grad 2
b=[242.1 237.5 177; 114.6 186.5 202];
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

b=[120 92.5 90; 184.8 170.3 140];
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

b=[90 107.8 156.4; 80 41.2 28.3];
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

title("Contur cap Minni")
hold off