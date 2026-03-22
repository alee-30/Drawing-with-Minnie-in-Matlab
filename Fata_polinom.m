function []= Fata_polinom()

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
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')

t=1/2;
b1=zeros(2,3); b2=zeros(2,2);
b3=zeros(2,1);
for i=1:3
b1(:,i)=b(:,i)*(1-t)+b(:,i+1)*t;
end
for i=1:2
b2(:,i)=b1(:,i)*(1-t)+b1(:,i+1)*t;
end
b3(:,1)=b2(:,1)*(1-t)+b2(:,2)*t;
plot(b1(1,:),b1(2,:),'g*');
plot(b1(1,:),b1(2,:),'g-');
plot(b2(1,:),b2(2,:),'k*');
plot(b2(1,:),b2(2,:),'k-');
plot(b3(1,:),b3(2,:),'m*');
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
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')

t=1/2;
b1=zeros(2,3); b2=zeros(2,2);
b3=zeros(2,1);
for i=1:3
b1(:,i)=b(:,i)*(1-t)+b(:,i+1)*t;
end
for i=1:2
b2(:,i)=b1(:,i)*(1-t)+b1(:,i+1)*t;
end
b3(:,1)=b2(:,1)*(1-t)+b2(:,2)*t;
plot(b1(1,:),b1(2,:),'g*');
plot(b1(1,:),b1(2,:),'g-');
plot(b2(1,:),b2(2,:),'k*');
plot(b2(1,:),b2(2,:),'k-');
plot(b3(1,:),b3(2,:),'m*');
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
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')

t=1/2;
b1=zeros(2,3); b2=zeros(2,2);
b3=zeros(2,1);
for i=1:3
b1(:,i)=b(:,i)*(1-t)+b(:,i+1)*t;
end
for i=1:2
b2(:,i)=b1(:,i)*(1-t)+b1(:,i+1)*t;
end
b3(:,1)=b2(:,1)*(1-t)+b2(:,2)*t;
plot(b1(1,:),b1(2,:),'g*');
plot(b1(1,:),b1(2,:),'g-');
plot(b2(1,:),b2(2,:),'k*');
plot(b2(1,:),b2(2,:),'k-');
plot(b3(1,:),b3(2,:),'m*');
hold off;


%bot (CB grad 4)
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
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')
hold off

title("Fata Minni")
hold off