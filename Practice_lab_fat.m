clear all;
close all;


N = 21;
n = 0:1:N-1;
x1 = ones(1,N);
subplot(3,2,1);
stem(n,x1);
title('Unit Step signal');
xlabel('time');
ylabel('n');

% Generation of cosine Signal
x2 = 2*cos(pi*n *10);
subplot(3,2,2);
stem(n,x2);
title('Cosine Signal');
xlabel('t');ylabel('n');

%Generation of Sinusoidal Signal
x3 = 2*sin(pi*n*0.10);
subplot(3,2,3);
stem(n,x3);
title('Sinusoidal Signal');
xlabel('t'); ylabel('n');
% Generate Ramp Signal
x4 = n;
subplot(3,2,4);
stem(n,x4);
title('Ramp Signal');
xlabel('t'); ylabel('n');

% Generation of Exponential Signal
x5 = 2.^n;
subplot(3,2,5);
stem(n,x5);
title('Exponential Signal');
xlabel('t');ylabel('n');

% unit impluse Signal
m = -4:1:4;
x6 = [zeros(1,4),1,zeros(1,4)];
subplot(3,2,6);
stem(m,x6);
title('Unit Impluse Signal');
xlabel('t');ylabel('n');

% -------------------------------------------------------------------------------
