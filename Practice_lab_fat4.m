x = [1 2 3];
h1 = [ 1 2];
h2 = [-1 1];

y_cascade = conv(h1, h2); % cascade System
y1 = conv(x, y_cascade);
y2 = conv(x, h1) + conv(x, h2); % parallel System
subplot(3,2,1);
stem(y1);
subplot(3,2,2);
stem(y2);


% Continuous Time Linear Convolution 
t = -2: 0.01: 2;
x1 = (t>=0) & (t<=1);
x2 = (t>=0) & (t<=1);
y = conv(x1, x2);
ty = linspace(2*min(t), 2*max(t), length(y));

% 
dt = 0.001;
t = -1:dt:1;
x = exp(-abs(t));
h = (t>=0);
y = conv(x, h) *dt;
t2 = 2*t(1): dt : 2*t(end);
plot(t2, y);