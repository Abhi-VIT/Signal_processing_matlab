%program to compute the DFT/IDFT of a sequence without using the inbuilt functions
clc;
clear all;
close all;
xn = input('Enter the sequence x(n)'); % Get the sequence from user
ln = length(xn); %find the length of the sequence 
xk = zeros(1,ln); %initialise an array of same size as that of input sequence
ixk = zeros(1,ln); % initialise an array of same size as that of input sequence
% DFT of the sequence
for k =0: ln-1
    for n =0:ln-1
        xk(k+1) = xk(k+1) + (xn(n+1)*exp((-i)*2*pi*k*n/ln));
    end
end
disp('magxk='); disp(abs(xk));
disp('phasexk='); disp(angle(xk));
%plot the input sequence
t=0: ln-1;
subplot(221);
stem(t,xn);
ylabel('Amplitude');xlabel('Time Index');
title('Input Sequence');
magnitude = abs(xk); % Find the magnitude of individual DFT points
% code block to plot the magnitude response
% ----------------------------------------------------%
t = 0:ln-1;
subplot(2,2,2);
stem(t, magnitude);
ylabel('Amplitude'); xlabel('K');
title ('Magnitude Response');

phase = angle(xk); % Find the phases of individual DFT points 
% code block to plot the magnitude sequence
t = 0: ln-1;
subplot(223);
stem(t, phase);
ylabel('Phase'); xlabel('K');
title('Phase Response');
% Code block to find the IDFT of the sequence
for n=0:ln-1
    for k =0:ln-1
        ixk(n+1) = ixk(n+1) + (xk(k+1)*exp(i*2*pi*k*n/ln));
    end
end
ixk = ixk./ln;
disp('ixk=');disp(ixk);
%code block to plot the input sequence
t = 0: ln-1;
subplot(224);
stem(t,xn);
ylabel('Amplitude');xlabel('Time Index');
title('IDFT sequence');

% Inbuild command to find dft and IDFT
clc;
clear all;
xn = input('Enter the Sequence');
N = length(xn);
n =0:1:N-1;
subplot(2,2,1);
%display input sequence
stem(n,xn);
xlabel('n');ylabel('xn');
title('Input Sequence');
% display fft
xk=fft(xn,N);
disp('Amplitude:');
disp(abs(xk));
disp('Phase:');disp(angle(xk));
k=0:1:N-1;
subplot(2,2,2);
stem(k,abs(xk));
xlabel('k');ylabel('xk');
title('DFT');
% display phase
subplot(2,2,3);
stem(k,angle(xk));
xlabel('k');ylabel('xk');
title('Angle');
% Display IDFT
x=ifft(xk,N);
disp('IDFT:');disp(x);
n=0:1:N-1;
subplot(2,2,4);
stem(n,abs(x));
xlabel('n');ylabel('xn');
title('IDFT');
