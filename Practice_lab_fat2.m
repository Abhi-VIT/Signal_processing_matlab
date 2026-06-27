% Linear Convolution of Two signals 
x1 = input("Enter the first Array"); % enter [ 1 2 3 4 5 6 ]
x2 = input('Enter the second Array'); % Enter [ 1 2 3 4 5 6 ]
x3 = conv(x1,x2);
subplot(3,2,1);
plot(x3);
title('Linear Convolution Result');
xlabel('Sample Index');
ylabel('Amplitude');


% Continuous time Elementary Signal 
t = -1:1e-3:1;
A = 1;
f = 3;
x4 = A* sin(2*pi*f*t);
subplot(3,2,2);
stem(t,x4);
title("Continuous Time Elementary Signal");
xlabel('T (s)');ylabel('n');

% Discrete Time elementary Signal 
n = -10:10;
A = 1;
omega = pi/4;
x5 = A * cos(omega * n);
subplot(3,2,3);
stem(n, x5);
title("Discrete Time Elementary Signal");
xlabel('n'); ylabel('Amplitude');

% Discrete convolution
n1 = 0:10;
n2 = 0:6;
x = [1 2 3 2 1 0 0 0 0 0 0];
h = [1 -1 2 1 0 0 0];
x1 = conv(x,h);
y = (n1(1)+ n2(1)): (n1(end)+n2(end));
subplot(3,2,4);
stem(y, x1);
title("Discrete Convolution Result");
xlabel('n'); ylabel('Amplitude');

% continuous time Convolution
dt = 1e-3;
t = -1 : dt : 1;
x = (t>=0 & t<=1);
h = (t>=0 & t<=0.5);

x1 = conv(x,h)*dt;
y = (t(1) + t(1)) :dt : (t(end) + t(end));
subplot(3,2,5);
stem(y,x1);
title('Continuous Time Convolution');

