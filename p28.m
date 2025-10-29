N=5;
n=0:N-1;
x=zeros(1,N);
x(1)=1;
subplot(3,3,1);
stem(n, x, '.');grid;
N=10;
n=0:N-1;
x=ones(1,N);
x(1:3)=0;
subplot(3,3,2);
stem(n,x,'.');grid;
n0=0;
n01=4;
n1=-10;
n2=10;
n=n1:n2;
x=[(n-n0)>=0];
x1=[(n-n01+1)<=0];
x=x.*x1;
subplot(3,3,3);
stem(n,x,'.');grid;
fs=5000;
t=0:1/fs:1;
y=sawtooth(2*pi*50*t,0.5);
subplot(3,3,4);
plot(t,y);grid;
axis([0 0.2 -1 1])
fs=1000;
t=0:1/fs:0.05;
y=square(2*pi*60*t,50);
subplot(3,3,5);
plot(t,y);grid;
t=-5:0.01:5;
y=sinc(t);
subplot(3,3,6);
plot(t,y);grid;
fs=5000;
t=0:1/fs:1;
y=sawtooth(2*pi*50*t,1);
subplot(3,3,7);
plot(t,y);grid;
axis([0 0.2 -1 1])
% 第8个子图 - 三角脉冲
t=linspace(-2,2,1000);
y1=tripuls(t,2);  % 修复：使用正确的时间向量和参数
subplot(3,3,8);
plot(t,y1);grid;  % 修复：绘制y1而不是y

% 第9个子图 - 矩形脉冲
t=linspace(-2,2,1000);
y1=rectpuls(t,1);
subplot(3,3,9);
plot(t,y1);grid;