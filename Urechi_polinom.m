function []= Urechi_polinom()
hold on

%urechea dreapta cu Casteljau de grad 4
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
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
fill(f(1,:),f(2,:),'k')

t=1/2;
b1=zeros(2,4); 
b2=zeros(2,3);
b3=zeros(2,2);
b4=zeros(2,1);
for i=1:4
    b1(:,i)=b(:,i)*(1-t)+b(:,i+1)*t;
end
for i=1:3
    b2(:,i)=b1(:,i)*(1-t)+b1(:,i+1)*t;
end
for i=1:2
    b3(:,i)=b2(:,i)*(1-t)+b2(:,i+1)*t;
end
b4(:,1)=b3(:,1)*(1-t)+b3(:,2)*t;

plot(b1(1,:),b1(2,:),'g*');
plot(b1(1,:),b1(2,:),'g-');
plot(b2(1,:),b2(2,:),'k*');
plot(b2(1,:),b2(2,:),'k-');
plot(b3(1,:),b3(2,:),'g*');
plot(b3(1,:),b3(2,:),'g-');
plot(b4(1,:),b4(2,:),'m*');

hold off

%urechea stanga cu Casteljau de grad 4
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
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
fill(f(1,:),f(2,:),'k')

t=1/2;
b1=zeros(2,4); 
b2=zeros(2,3);
b3=zeros(2,2);
b4=zeros(2,1);
for i=1:4
    b1(:,i)=b(:,i)*(1-t)+b(:,i+1)*t;
end
for i=1:3
    b2(:,i)=b1(:,i)*(1-t)+b1(:,i+1)*t;
end
for i=1:2
    b3(:,i)=b2(:,i)*(1-t)+b2(:,i+1)*t;
end
b4(:,1)=b3(:,1)*(1-t)+b3(:,2)*t;

plot(b1(1,:),b1(2,:),'g*');
plot(b1(1,:),b1(2,:),'g-');
plot(b2(1,:),b2(2,:),'k*');
plot(b2(1,:),b2(2,:),'k-');
plot(b3(1,:),b3(2,:),'g*');
plot(b3(1,:),b3(2,:),'g-');
plot(b4(1,:),b4(2,:),'m*');


title("Urechi Minni")
hold off