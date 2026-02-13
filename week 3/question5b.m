function  question5b()

% Exercise 2.4, Q5(b): Quadratic interpolation of e^x using Chebyshev points on [0,2]
% and comparison of true error vs the general error bound from the notes.

    close all; clc;

    %% 1) Chebyshev points for n=2 on [0,2]
    % Option A (as in the notes): use 'cheby' to get T_{n+1}(x) and take its roots
    n = 2;
    cT = cheby(n+1);                 % coefficients of T_{3}(x) (since n+1 = 3)
    r  = sort(roots(cT));            % roots in [-1,1]
    a = 0; b = 2;
    chebpts = (r*(b - a) + (a + b))/2;  % map [-1,1] -> [0,2]

    % Option B (fallback) – direct formula for Chebyshev nodes of first kind:
    % j=1..n+1; rj = cos((2*j-1)*pi/(2*(n+1))), then map rj -> [a,b]
    % j = 1:(n+1);
    % r_alt = cos((2*j-1)*pi/(2*(n+1)));
    % chebpts = (r_alt*(b-a) + (a+b))/2;

    fprintf('Chebyshev nodes on [0,2]:\n'); disp(chebpts.');

    %% 2) Build the quadratic interpolant P2 with your course helper
    % y-values are e^x at those nodes
    c = lipdata(chebpts, exp(chebpts));     % returns [a b c] for a*x^2 + b*x + c
    fprintf('Interpolant coefficients [a b c] for a*x^2 + b*x + c:\n'); disp(c);

    % (Optional) cross-check vs handout’s polynomial:
    % Expect close to: [1.4462   0.1786   1.0935]
    % (Small diffs may occur due to rounding of nodes.) 

    %% 3) Plot interpolant vs true function on [0,2]
    x = linspace(0,2,1001);
    ypoly = polyval(c, x);
    ytrue = exp(x);

    figure('Color','w'); 
    plot(x, ytrue, 'r', 'LineWidth', 2); hold on; grid on;
    plot(x, ypoly, 'b--', 'LineWidth', 2);
    plot(chebpts, exp(chebpts), 'ko', 'MarkerFaceColor', 'k');
    xlabel('x'); ylabel('y');
    title('Quadratic interpolation of e^x using Chebyshev points (Q5b)');
    legend('e^x (true)', 'P_2(x) (Chebyshev)', 'Interpolation nodes', 'Location', 'NorthWest');

    %% 4) True error vs general error bound
    % Error theorem (n=2): |f(x)-P2(x)| <= max_{ε in [0,2]} |f^{(3)}(ε)| * |(x-x0)(x-x1)(x-x2)| / 6
    % For f(x)=e^x, f^{(3)}(ε)=e^ε; max on [0,2] is e^2 ≈ 7.3891 (handout).
    x0 = chebpts(1); x1 = chebpts(2); x2 = chebpts(3);
    bound = (exp(2)/6) * abs((x - x0).*(x - x1).*(x - x2));  % general error bound
    true_err = abs(ytrue - ypoly);

    figure('Color','w');
    plot(x, true_err, 'b', 'LineWidth', 2); hold on; grid on;
    plot(x, bound, 'r--', 'LineWidth', 2);
    xlabel('x'); ylabel('Error magnitude');
    title('True error vs general error bound (Q5b)');
    legend('|e^x - P_2(x)|', '(e^2/6)*|(x-x_0)(x-x_1)(x-x_2)|', 'Location', 'NorthWest');

    % Print useful diagnostics
    [max_true_err, idx] = max(true_err);
    fprintf('Max true error on [0,2]: %g at x ≈ %g\n', max_true_err, x(idx));
    fprintf('Max bound on [0,2]:     %g\n', max(bound));

end