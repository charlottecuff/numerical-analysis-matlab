function cwQuestion1aparti()
% Using the 'classic' lIP to find the P3(x) (the cubic interpolation
% polynomial.) 
%f(x) = (1 +r)*x*sin(x)

r = 0.8
syms x

% x values:
x0 = 0.0500
x1 = 0.6200
x2 = 1.3400
x3 = 1.5708

% y values: 
y0 = 0.0045
y1 = 0.6484
y2 = 2.3480
y3 = 2.8274

% finding all four Lagrange basis:
L0 = (x-x1)*(x-x2)*(x-x3)/((x0-x1)*(x0-x1)*(x0-x2))
L1 = (x-x0)*(x-x2)*(x-x3)/((x1-x0)*(x1-x2)*(x1-x3))
L2 = (x-x0)*(x-x1)*(x-x3)/((x2-x0)*(x2-x1)*(x2-x3))
L3 = (x-x0)*(x-x1)*(x-x2)/((x3-x0)*(x3-x1)*(x3-x2))

P3 = y0*L0 + y1*L1 + y2*L2 + y3*L3

end