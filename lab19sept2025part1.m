% Fast Fourier Transformation
% Creating a Noisy Sinal
Fs = 1000;
T = 1/Fs;
L = 1000; 
t = (0:L-1)*T;


S = 0.8 + 0.7*sin(2*pi*50*t) + sin(2*pi*120*t);
X = S + 2*randn(size(t));
subplot(3, 1, 1)
plot(1000*t, X)
title("Signal Corrupted with Zero-Mean Random Noise")
xlabel("t (milliseconds")
ylabel("X(t)")

Y = fft(X);

subplot(3, 1, 2)
plot(Fs/L*(0:L-1), abs(Y), "LineWidth",3)
title("Complex Magnitude of fft Spectrum")
xlabel("f (hz)")
ylabel("|fft(X)|")

subplot(3,1,3)
plot(Fs/L*(-L/2:L/2-1), abs(fftshift(Y)), "LineWidth", 3)
title("fft Spectrum in the Positive and Negative Frequencies")
xlabel("f (hx)")
ylabel("|fft(X)")