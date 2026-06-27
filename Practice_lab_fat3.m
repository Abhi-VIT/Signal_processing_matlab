
% System Response within linear System (Cascade and Parallel)
x = [1 2 3];
h1 = [1 1];
h2 = [-1 1];

h_cascade = conv(h1, h2) % cascade System
y1 = conv(x, h_cascade) 
y2 = conv(x,h1) + conv(x, h2);

subplot(2,1,1); stem(y1); title('Cascade System');
subplot(2,1,2); stem(y2); title('Parallel System');

% 6. Circular Convolution of Two Discrete Signals

x = [1 2 3 4];
h = [1 1 1 1];
N = length(x);
y = ifft(fft(x,N) .* fft(h,N));
figure('Name', 'circular Convolution');
subplot(3,1,1);
stem(0:N-1, real(y));


% 7. Direct Computation of DFT


x = [1 2 3 4];    % Input sequence
N = length(x);
X = zeros(1, N);  % Initialize output

for k = 1:N
    for n = 1:N
        X(k) = X(k) + x(n)*exp(-1j*2*pi*(k-1)*(n-1)/N);
    end
end

figure('Name', 'Direct Computation of DFT')
stem(abs(X), 'filled');
title('Direct DFT Magnitude');
xlabel('Frequency Index (k)');
ylabel('|X(k)|');
grid on;



% 8. Fast Fourier Transform (FFT)

% Define a discrete-time signal
x = [1 2 3 4];

% Compute FFT
X = fft(x);

% Frequency axis
N = length(x);
f = 0:N-1;

% Plot magnitude and phase
figure;

subplot(2,1,1);
stem(f, abs(X), 'filled');
title('Magnitude Spectrum');
xlabel('Frequency Index'); ylabel('|X(k)|');
grid on;

subplot(2,1,2);
stem(f, angle(X), 'filled');
title('Phase Spectrum');
xlabel('Frequency Index'); ylabel('?X(k)');
grid on;
