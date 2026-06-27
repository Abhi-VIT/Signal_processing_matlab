%amplitude spectrum 
% The amplitude spectrum represents the magnitude of the frequency components 
% present in a signal. It is obtained by taking the Fourier Transform of the 
% signal and calculating the absolute value of the complex numbers resulting 
% from the transformation. The amplitude spectrum provides insight into the 
% strength of different frequency components in the signal.


%phase Spectrum 
% The phase spectrum represents the phase angle of the frequency components 
% present in a signal. It is obtained by taking the Fourier Transform of the 
% signal and calculating the angle of the complex numbers resulting from the 
% transformation. The phase spectrum provides insight into the timing 
% information of the different frequency components in the signal.


%AIM: - DEVELOP A MATLAB PROGRAM TO COMPUTE DFT AND IDFT OF GIVEN SIGNAL


%program to compute the DFT/IDFT of a sequence without using the inbuilt functions
clc;
clear all;
close all;
xn=input('Enter the sequence x(n)'); %Get the sequencefrom user
ln=length(xn); %find the length of the sequence
xk=zeros(1,ln); %initilise an array of same size as that of input sequence
ixk=zeros(1,ln); %initilise an array of same size as that of input sequence
% DFT of the sequence
for k=0:ln-1
    for n=0:ln-1
        xk(k+1)=xk(k+1)+(xn(n+1)*exp((-i)*2*pi*k*n/ln));
    end
end
disp('magxk='); disp(abs(xk));
disp('phasexk='); disp(angle(xk));
% plot the input sequence
t=0:ln-1;
subplot(221);
stem(t,xn);
ylabel('Amplitude'); xlabel('Time Index');
title('Input Sequence');
magnitude=abs(xk); % Find the magnitudes of individual DFT points
%code block to plot the magnitude response

t=0: ln-1;
subplot(2,2,2);
stem(t, magnitude);
ylabel('Amplitude'); xlabel('K');
title('Magnitude Response');

phase = angle(xk); % Find the phase of individual DFT points
%code block to plot the magnitude sequence
t = 0: ln-1;
subplot(223);
stem(t,phase);
ylabel('phase'); xlabel('K');
title('Phase Response');
%Code block to find the IDFt of the sequnece
for n = 0: ln-1
    for k =0: ln-1
        ixk(n+1) = ixk(n+1) + (xk(k+1)*exp(i*2*pi*k*n/ln));
    end
end
ixk = ixk./ln;
disp('ixk='); disp(ixk);
%code block to plot the input sequence
t=0: ln-1;
subplot(224);
stem(t,xn);
ylabel('Amplitude');xlabel('Time Index');
title('IDFT sequence');