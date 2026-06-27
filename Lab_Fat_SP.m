% 1. Generation of Continuous Time Elementary Signal

clc; clear; close all;
t = -2:0.01:2;
x1 = sin(2*pi*2*t); % Sine
x2 = cos(2*pi*2*t); % Cosine
x3 = exp(-t);       % Exponential
x4 = heaviside(t);  % Unit step
x5 = t==0;          % Impulse

subplot(3,2,1); plot(t,x1); title('Sine Signal');
subplot(3,2,2); plot(t,x2); title('Cosine Signal');
subplot(3,2,3); plot(t,x3); title('Exponential Signal');
subplot(3,2,4); plot(t,x4); title('Unit Step Signal');
subplot(3,2,5); stem(t,x5); title('Impulse Signal');


%---------------------------------------------------------------%
% 2. Generation of Discrete-Time Elementary Signal
clc; clear; close all;
n = -5:5;
x1 = sin(0.2*pi*n);
x2 = cos(0.2*pi*n);
x3 = (0.9).^n;
x4 = (n>=0);
x5 = (n==0);

subplot(3,2,1); stem(n,x1); title('Discrete Sine');
subplot(3,2,2); stem(n,x2); title('Discrete Cosine');
subplot(3,2,3); stem(n,x3); title('Exponential');
subplot(3,2,4); stem(n,x4); title('Unit Step');
subplot(3,2,5); stem(n,x5); title('Unit Impulse');

%---------------------------------------------------------------%
% 3. Continuous Time Linear Convolution

clc; clear; close all;
t = -2:0.01:2;
x1 = double((t >= 0) & (t <= 1));   % Rectangular pulse 1
x2 = double((t >= 0) & (t <= 2));   % Rectangular pulse 2
y = conv(x1, x2) * 0.01;             % 0.01 = time step ?t
ty = linspace(2*min(t), 2*max(t), length(y));
plot(ty, y, 'LineWidth', 1.5);
xlabel('Time');
ylabel('Amplitude');
title('Continuous-Time Linear Convolution');
grid on;


%---------------------------------------------------------------%
% 4. Discrete Time Linear Convolution

clc; clear; close all;
x = [1 2 3];
h = [1 1 1];
y = conv(x,h);
stem(y); title('Discrete Time Linear Convolution');
xlabel('sample index n'); ylabel('Amplitude');

% Display the result
fprintf('Input signal x[n]: [ %s ]\n', num2str(x));
fprintf('Impulse response h[n]: [ %s ]\n', num2str(h));
fprintf('Output y[n] = x[n] * h[n]: [ %s ]\n', num2str(y));


%---------------------------------------------------------------%
% 5. System Response within Linear Convolution (Cascade & Parallel)

clc; clear; close all;
x = [1 2 3];
h1 = [1 1]; % System 1
h2 = [1 -1]; % System 2

h_cascade = conv(h1,h2);  % Cascaded system
y1 = conv(x,h_cascade);

y2 = conv(x,h1) + conv(x,h2); % Parallel system

subplot(2,1,1); stem(y1); title('Cascade System Response');
subplot(2,1,2); stem(y2); title('Parallel System Response');


%---------------------------------------------------------------%
% 6. Circular Convolution of Two Discrete Signals

clc; clear; close all;
x = [1 2 3 4];
h = [1 1 1 1];

N = length(x); % assuming same length
Y = ifft(fft(x, N) .* fft(h, N));

stem(0:N-1, real(Y), 'filled');
title('Circular Convolution');
xlabel('n');
ylabel('Amplitude');
grid on;

%---------------------------------------------------------------%
% 7. Direct Computation of DFT

clc; clear; close all;

x = [1 2 3 4];    % Input sequence
N = length(x);
X = zeros(1, N);  % Initialize output

for k = 1:N
    for n = 1:N
        X(k) = X(k) + x(n)*exp(-1j*2*pi*(k-1)*(n-1)/N);
    end
end

stem(abs(X), 'filled');
title('Direct DFT Magnitude');
xlabel('Frequency Index (k)');
ylabel('|X(k)|');
grid on;

%---------------------------------------------------------------%
% 8. Fast Fourier Transform (FFT)

clc; clear; close all;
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

%---------------------------------------------------------------%
% 9. Image Analysis (Frequency Response using FFT)

clc; clear; close all;

img = imread('cameraman.tif');   % Load sample image
imshow(img); title('Original Image');

F = fft2(double(img));           % 2D FFT
Fshift = fftshift(F);            % Shift DC to center
mag = log(1 + abs(Fshift));      % Log magnitude for visibility

figure;
imshow(mag, []); 
title('Frequency Response using FFT');







