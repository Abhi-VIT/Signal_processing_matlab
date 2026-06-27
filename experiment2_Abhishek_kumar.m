%Aim: - Develop a Matlab program to compute linear convolution of two signals.
clc;
clear all;
close all;
x1=input("Enter the inputl");
subplot(3,2,1);
stem(x1);
title('1st input sequence');
x2=input("Enter the input2:");
subplot(3,1,2);
stem(x2);
title('2nd input sequence');
x3 = conv(x1, x2);
disp('x3=');disp(x3);
subplot(3,1,3);
stem(x3);
title('Convolution of x1 and x2');
