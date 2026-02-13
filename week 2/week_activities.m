% Finding the Lagrange interpolating polynomial error
syms x 

% Find the third derivative of log10(x)
f = log10(x);
f_prime_3 = diff(f, 3);
disp('Third derivative of log10(x):')
disp(f_prime_3)

% Recap of part A:
x0 = 6;
x1 = 8;
x2 = 9;

y0 = log10(x0);
y1 = log10(x1);
y2 = log10(x2);

L0 = (x-x1)*(x-x2)/((x0-x1)*(x0-x2));
L1 = (x-x0)*(x-x2)/((x1-x0)*(x1-x2));
L2 = (x-x0)*(x-x1)/((x2-x0)*(x2-x1));

% Calculate P2(x):
P2 = y0*L0 + y1*L1 + y2*L2;
coeffs = sym2poly(P2);
P2_at_7 = double(subs(P2, x, 7));

fprintf('\nP2(7) = %.6f\n', P2_at_7);
fprintf('Actual log10(7) = %.6f\n', log10(7));
fprintf('Actual error = %.6f\n\n', abs(log10(7) - P2_at_7));

% ===== UPPER BOUND TO THE ERROR =====
% Error formula: |f(x) - Pn(x)| ≤ (1/(n+1)!) * max|f^(n+1)(ξ)| * |∏(x-xi)|
% For n=2: |f(x) - P2(x)| ≤ (1/3!) * max|f'''(ξ)| * |(x-x0)(x-x1)(x-x2)|

% Step 1: Find the maximum of |f'''(x)| on [6, 9]
% f'''(x) = -2/(x³ * ln(10))
% This is a decreasing function, so max occurs at x = 6
f3_at_x = matlabFunction(f_prime_3);  % Convert to numeric function
x_range = linspace(6, 9, 100);
f3_values = abs(f3_at_x(x_range));
max_f3 = max(f3_values);

fprintf('Maximum of |f''(x)| on [6,9] occurs at x=6:\n');
fprintf('max|f''(x)| = %.6f\n\n', max_f3);

% Step 2: Calculate |(x-x0)(x-x1)(x-x2)| at x=7
x_eval = 7;
omega = abs((x_eval - x0) * (x_eval - x1) * (x_eval - x2));
fprintf('|(7-6)(7-8)(7-9)| = |%d × %d × %d| = %.1f\n', ...
    (x_eval-x0), (x_eval-x1), (x_eval-x2), omega);

% Step 3: Calculate the error bound
error_bound = (1/factorial(3)) * max_f3 * omega;

fprintf('\nError bound formula:\n');
fprintf('Error <= (1/3!) × max|f''(ξ)| × |(x-x0)(x-x1)(x-x2)|\n');
fprintf('Error <= (1/6) × %.6f × %.1f\n', max_f3, omega);
fprintf('Error <= %.6f\n\n', error_bound);

% Compare with actual error
actual_error = abs(log10(7) - P2_at_7);
fprintf('Actual error: %.6f\n', actual_error);
fprintf('Error bound:  %.6f\n', error_bound);
fprintf('Actual error < Error bound: %s\n', string(actual_error < error_bound));

%--------------------------------------
% producing the graph for this:
% % % x= 5:0.0001:10; % x range for plotting
% % % xvals = [6 8 9]
% % % yvals = log10(xvals)
% % % c= lipdata (xvals,yvals) % gives the coefficients of P2
% % % yp2 = polyval(c,x); % Evalualte P2 at all elements of x
% % % plot(x,(2/(216*log(10)))*abs((x-6).*(x-8).*(x-9))/6,'LineWidth',2)
% % % hold on; grid on;
% % % plot(x,abs(yp2-log10(x)),'LineWidth',2)
% % % xlabel('x values')
% % % ylabel('y values')

%-----------------------------------------
% Exercise 2.4 Question 2(a)
syms x
diff(sin(x),3)

% Exercise 2.4 Question 2(b)
% % x = -0.5:0.001:2.5;
% % xvals = [0 0.1 0.2];
% % yvals = sin(xvals);
% % c = lipdata(xvals, yvals);
% % yp2 = polyval(c, x);
% % 
% % % Since x is a vector, we need to use .* instead of just * for multiplication.
% % plot(x, abs(x.*(x-0.1).*(x-0.2))/6, 'LineWidth', 2)
% % hold on; grid on;
% % plot(x, abs(yp2-sin(x)), 'LineWidth', 2)
% % xlabel('x values')  % FIXED: xlabel() is a function, not assignment
% % ylabel('y values')  % FIXED: ylabel() is a function, not assignment
% % legend('General error bound', 'True error', 'Location', 'best')
% % title('Lagrange Interpolation Error for sin(x)')

% Exercise 2.4 Question 3(a)
% Data
x = [10 20 30 40];
y = [1.3479 1.3639 1.3811 1.3997];

% Lagrange interpolation coefficients
c = lipdata(x, y);    

% Evaluate at 13%
n13 = polyval(c, 13)

% Exercise 2.4 Question 3(b)
c= lipdata(y,x)
polyval(c,1.37)

%-----------------------------
% Exercise 2.4 Question 4
day = [0 6 10 13 17 20 18]
samp1 = [6.67 17.33 42.67 37.33 30.10 29.31 28.74]
samp2 = [6.67 16.11 18.89 15.00 10.56 9.44 8.89]
c1= lipdata(day, samp1)
c2 = lipdata(day, samp2)
x = 0:0.001:28;
y1 = polyval(c1,x);
plot (x,y1,'r')
hold on; grid on;
plot(day, samp1,'rX')
y2 = polyval(c2,x)
plot(x,y2,'b')
plot(day,samp2,'b O')

xp = linespace(-1,1,5)
c = lipfun(xp,'trig1')
x = -1:0.01:1; y=sin(x)
yp = polyval(c,x);
plot(x,abs(yp-y))


