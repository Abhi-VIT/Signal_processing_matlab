% Time resolution and range
dt = 0.01;
t_h = 0:dt:17;     % h(t) is nonzero from t=0 to t=17
t_x = 0:dt:100;    % x(t) is nonzero from t=0 to t=100

% Define h(t) and x(t)
h = (0.5).^t_h;
x = (0.2).^t_x;

% Convolution approximation (numerical integration)
y = conv(h, x) * dt;

% Time vector for output
t_y = 0:dt:(length(y)-1)*dt;

% Plot all signals in one figure using subplots
figure;

% Plot h(t)
subplot(3,1,1);
plot(t_h, h, 'LineWidth', 1.5);
title('h(t) = 0.5^t [u(t) - u(t-17)]');
xlabel('Time (t)'); ylabel('Amplitude');
grid on;

% Plot x(t)
subplot(3,1,2);
plot(t_x, x, 'LineWidth', 1.5);
title('x(t) = 0.2^t [u(t) - u(t-100)]');
xlabel('Time (t)'); ylabel('Amplitude');
grid on;

% Plot y(t)
subplot(3,1,3);
plot(t_y, y, 'LineWidth', 1.5);
title('y(t) = h(t) * x(t) (Continuous-Time Convolution)');
xlabel('Time (t)'); ylabel('Amplitude');
grid on;