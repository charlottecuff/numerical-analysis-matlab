x = -0.5:0.001:2.5;
xvals = [0 1 2]
yvals = exp(xvals)
c = lipdata(xvals, yvals)
yp2 = polyval(c,x);

%Since x is a vector, we need to use .* instead of just * for multiplication.
plot(x, 7.3891*abs(x.*(x-1).*(x-2))/6,'LineWidth',2)
hold on; grid on;
plot(x,abs(yp2-exp(x)), 'LineWidth',2)
xlabel= ('x values')
ylabel= ('y values')