% Question 1(a): Linear Interpolation for log10(7)

% Given data points
x0 = 6;
x1 = 8;
y0 = log10(6);
y1 = log10(8);

% Display the y-values
fprintf('y0 = log10(6) = %.4f\n', y0);
fprintf('y1 = log10(8) = %.4f\n', y1);

% Linear interpolation formula: P1(x) = y0 + (y1 - y0)/(x1 - x0) * (x - x0)
% This can be written as: P1(x) = mx + c where m is the slope

% Calculate slope
m = (y1 - y0) / (x1 - x0);

% Calculate y-intercept
c = y0 - m * x0;

fprintf('\nLinear interpolation formula:\n');
fprintf('P1(x) = %.4fx + %.4f\n', m, c);

% Evaluate P1(7)
x_eval = 7;
P1_7 = m * x_eval + c;
fprintf('\nP1(7) = %.4f\n', P1_7);

% Find actual value of log10(7)
actual_log10_7 = log10(7);
fprintf('log10(7) = %.4f\n', actual_log10_7);

% Calculate error
error = abs(actual_log10_7 - P1_7);
fprintf('\nError = |log10(7) - P1(7)| = %.4f\n', error);

% Extra task: Reproduce the graph
figure;
hold on;

% Plot the actual log10 function
x_curve = linspace(5.5, 8.5, 100);
y_curve = log10(x_curve);
plot(x_curve, y_curve, 'b-', 'LineWidth', 1.5, 'DisplayName', 'log10(x)');

% Plot the linear interpolation line P1(x)
x_line = [x0, x1];
y_line = [y0, y1];
plot(x_line, y_line, 'r--', 'LineWidth', 1.5, 'DisplayName', 'P1(x)');

% Mark the data points
plot(x0, y0, 'rx', 'MarkerSize', 10, 'LineWidth', 2);
plot(x1, y1, 'rx', 'MarkerSize', 10, 'LineWidth', 2);

% Mark the interpolated point at x=7
plot(x_eval, P1_7, 'rx', 'MarkerSize', 10, 'LineWidth', 2);

% Add labels and formatting
xlabel('x values');
ylabel('y values');
grid on;
legend('Location', 'northwest');
xlim([5.5, 8.5]);
title('Linear Interpolation of log10(x)');

hold off;