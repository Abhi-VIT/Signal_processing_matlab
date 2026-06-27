%% dsp_examples.m
% Demonstrates:
% 1) Continuous-time elementary signals
% 2) Discrete-time elementary signals
% 3) Continuous-time linear convolution (numeric)
% 4) Discrete-time linear convolution
% 5) System response via linear convolution (cascade & parallel)
% 6) Circular convolution of discrete signals
% 7) Direct DFT computation
% 8) FFT computation
% 9) Image frequency analysis using FFT2
%
% Save as dsp_examples.m and run. Use MATLAB editor section run (%%).

close all; clear; clc;

%% 1) Generation of Continuous-Time Elementary Signal
% We'll approximate continuous time using a fine time vector.
t = -1:1e-3:1;            % continuous-time vector (approx)
A = 1;                    % amplitude
f = 3;                    % frequency in Hz
x_ct = A * sin(2*pi*f*t); % continuous-time sinusoid

figure('Name','1 Continuous-time signal');
plot(t, x_ct, 'LineWidth', 1.2);
xlabel('t (s)'); ylabel('x_{ct}(t)');
title('Continuous-time sinusoid: x(t)=sin(2\pi f t)');
grid on; xlim([-0.5 0.5]);

%% 2) Generation of Discrete-Time Elementary Signal
n = -10:10;               % discrete-time index
A = 1;                    % amplitude
omega = pi/4;             % digital frequency (radians/sample)
x_dt = A * cos(omega * n);

figure('Name','2 Discrete-time signal');
stem(n, x_dt, 'filled');
xlabel('n'); ylabel('x[n]');
title('Discrete-time cosine: x[n]=cos(\omega n)');
grid on;

%% 3) Performing Continuous-Time Linear Convolution (numeric)
% We'll convolve two continuous-time pulses using numeric convolution and
% multiply by dt to approximate integral.
dt = 1e-3;
t1 = -0.5:dt:0.5;
t2 = -0.5:dt:0.5;

% Example: two rectangular pulses of different widths
x1 = double(abs(t1) <= 0.2);  % rect of width 0.4
x2 = double(abs(t2) <= 0.1);  % rect of width 0.2

y_ct = conv(x1, x2) * dt;     % numeric convolution approximating integral
t_y = (t1(1) + t2(1)) : dt : (t1(end) + t2(end));

figure('Name','3 Continuous-time convolution');
plot(t1,x1,'LineWidth',1.2); hold on;
plot(t2, x2,'LineWidth',1.2);
plot(t_y, y_ct, 'k','LineWidth',1.6);
legend('x_1(t)','x_2(t)','y(t)=x_1*x_2');
xlabel('t (s)'); title('Continuous-time linear convolution (numeric)');
grid on;

%% 4) Performing Discrete-Time Linear Convolution
% Two discrete sequences
n1 = 0:10;
n2 = 0:6;
x = [1 2 3 2 1 0 0 0 0 0 0]; % example finite sequence (len 11)
h = [1 -1 2 -1 0 0 0];       % example impulse response (len 6)

y = conv(x, h);              % discrete linear convolution
ny = (n1(1)+n2(1)) : (n1(end)+n2(end));

figure('Name','4 Discrete convolution');
subplot(3,1,1);
stem(n1, x, 'filled'); title('x[n]'); xlabel('n'); grid on;
subplot(3,1,2);
stem(n2, h, 'filled'); title('h[n]'); xlabel('n'); grid on;
subplot(3,1,3);
stem(ny, y, 'filled'); title('y[n]=x[n]*h[n]'); xlabel('n'); grid on;

%% 5) System Response within Linear Convolution (Cascaded and Parallel)
% Define two LTI systems with impulse responses h1 and h2
h1 = [0.5 0.5];      % simple averaging filter
h2 = [1 -0.5];       % simple highpass-ish
% Input x from previous section (or new)
x_in = x;

% Cascade: convolution of h1 and h2 is equivalent to applying one then the other
h_cascade = conv(h1, h2);
y_cascade = conv(x_in, h_cascade);

% Parallel: outputs of two systems (x*h1) + (x*h2)
y1 = conv(x_in, h1);
y2 = conv(x_in, h2);
y_parallel = y1 + y2;

n_y = 0 : (length(x_in) + length(h_cascade) - 2);

figure('Name','5 System responses');
subplot(3,1,1);
stem(0:length(h_cascade)-1, h_cascade, 'filled'); title('Cascade equivalent h_{cascade}[n]'); grid on;
subplot(3,1,2);
stem(n_y, y_cascade, 'filled'); title('Output - Cascade'); grid on;
subplot(3,1,3);
stem(0:length(y_parallel)-1, y_parallel, 'filled'); title('Output - Parallel (y1+y2)'); grid on;

%% 6) Performing Circular Convolution of Two Discrete Signals
% Use cconv for circular convolution. Choose N length >= max lengths or desired DFT length.
x_c = [1 2 3 4];
h_c = [1 1 0 0];
Ncirc = 4; % circular convolution length
y_circ = cconv(x_c, h_c, Ncirc);

figure('Name','6 Circular convolution');
subplot(3,1,1); stem(0:length(x_c)-1, x_c, 'filled'); title('x_c[n]'); grid on;
subplot(3,1,2); stem(0:length(h_c)-1, h_c, 'filled'); title('h_c[n]'); grid on;
subplot(3,1,3); stem(0:Ncirc-1, y_circ, 'filled'); title(['y_{circ}[n] (N=' num2str(Ncirc) ')']); grid on;

%% 7) Direct Computation of Discrete Fourier Transform (DFT)
x_dft = [1 2 3 4];
N = length(x_dft);
X_direct = zeros(1, N);
k = 0:N-1;
n_idx = 0:N-1;
for kk = 1:N
    X_direct(kk) = sum( x_dft .* exp(-1j*2*pi*(kk-1).*n_idx/N) );
end

% Compare with FFT
X_fft = fft(x_dft);

disp('Direct DFT vs FFT (should match):');
disp([X_direct; X_fft]);

%% 8) Computing Fast Fourier Transform (FFT) and plotting magnitude/phase
% Signal: sum of two cosines
fs = 100;                           % sampling freq (Hz)
t_s = 0:1/fs:1-1/fs;
sig = cos(2*pi*5*t_s) + 0.5*cos(2*pi*20*t_s);

Nfft = 1024;
S = fft(sig, Nfft);
f = (0:Nfft-1)*(fs/Nfft);

figure('Name','8 FFT of signal');
subplot(2,1,1);
plot(f, abs(S)); xlim([0 fs/2]); title('Magnitude |S(f)|'); xlabel('Frequency (Hz)'); grid on;
subplot(2,1,2);
plot(f, angle(S)); xlim([0 fs/2]); title('Phase angle(S(f))'); xlabel('Frequency (Hz)'); grid on;

%% 9) Image Analysis (Frequency Response of Image using FFT)
% Use built-in image or check if user has image. We'll use 'cameraman.tif' (MATLAB)
try
    I = imread('cameraman.tif');  % grayscale sample image shipped with MATLAB
catch
    % fallback: create synthetic image
    I = uint8(repmat(linspace(0,255,256),256,1));
end

Igray = im2double(I);
% Compute 2D FFT, shift to center
F = fft2(Igray);
Fshift = fftshift(F);
mag = log(1 + abs(Fshift)); % log magnitude for visibility

figure('Name','9 Image frequency response');
subplot(1,2,1);
imshow(Igray); title('Input image (grayscale)');
subplot(1,2,2);
imshow(mat2gray(mag)); title('Log magnitude of FFT (centered)');

% Optionally reconstruct image by inverse FFT to show no loss
Irec = real(ifft2(F));
maxErr = max(abs(Irec(:) - Igray(:)));
fprintf('Max reconstruction error (should be ~0): %g\n', maxErr);
