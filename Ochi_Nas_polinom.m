function []= Ochi_Nas_polinom()

hold on 

%nas (Casteljau grad 4)
b=[254 290 278 229.7 254; 109 132 175.5 157 109];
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
plot(b(1,:),b(2,:),'b-o','MarkerFaceColor','r')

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


%contur ochiul stang prima jumatate(Casteljau grad 4)
b=[208 208 196 175 181; 122.5 142.4 168.6 157.3 122.5];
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

%a doua jumatate
b=[208 208.7 195 182.8 181; 122.5 104.2 75 108 122.5];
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

%contur ochiul drept prima jumatate (curba Bezier grad 4)
b=[235 231.6 216.3 211.6 215.2; 130 157.2 161.7 144.2 126.8];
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

%ochiul drept a doua jumatate (curba Bezier grad 4)
b=[235 237.4 228.3 217 215.2; 130 114.6 89.8 112.5 126.8];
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

title("Ochi si nas Minni")
hold off