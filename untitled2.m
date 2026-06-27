%Aim: - Develop a Matlab program to generate discrete signals.
clc;
clear all;
close all;
N=21;
n=0:1:N-1;
% Generation of Unit step signal:
x1=ones(1,N);
subplot(3,2,1);
stem(n,x1);
xlabel('n');ylabel('x1(n)');
title('Unit Step Signal');
% Generation of Cosine signal:
x2=2*cos(0.1*pi*n);
subplot(3,2,2);
stem(n,x2);
xlabel('n');ylabel('x2(n)');
title('Cosine Signal');
% Generation of sinusoidal signal:
x2=2*sin(0.1*pi*n);
subplot(3,2,3);
stem(n,x2);
xlabel('n');ylabel('x2(n)');
title('sin Signal');
% Generation of  Ramp signal:
x3=n;
subplot(3,2,4);
stem(n,x3);
xlabel('n');ylabel('x3(n)');
title('Unit Ramp Signal');
% Generation of Exponential signal:
x4=2.^n;
subplot(3,2,5);
stem(n,x4);
xlabel('n');ylabel('x4(n)');
title('Exponential Signal'); 
% Generation of Unit Impulse:
m=-4:1:4;
subplot(3,2,6);
x5=[zeros(1,4),1,zeros(1,4)];
stem(m,x5);
xlabel('m'); ylabel('x5(m)');
title('Unit Impulse Signal');
