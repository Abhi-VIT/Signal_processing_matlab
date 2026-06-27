%Title: Execution of Overlap Add method 
clc;
clear all;
close all;
x = input('Enter the input sequence.');
subplot(3,1,1);
stem(x);
xlabel('n');ylabel('xn');
title('Input Sequence');

b = input('Enter the filter coeff.');
subplot(3,1,2);
stem(b);
xlabel('n'); ylabel('xn');
title('filter Coeff.');

n = 8;
y = fftfilt(b,x,n);
disp('y='); disp(y);
subplot(3,1,3);
stem(y);
xlabel('n'); ylabel('xn');
title('Output');