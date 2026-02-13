addpath('c:\Users\asus\Downloads\work(2)')
savepath
% Exercises 2.4: Question 1 (a) and (b) in MATLAB
syms x 

% Exercise 2.4, Question 1(a)
x0 = 6
x1 = 8

y0 = log10(x0)
y1 = log10(x1)

L0 = (x-x1)/(x0-x1)
L1 = (x-x0)/(x1-x0)

P1 = y0*L0 + y1*L1

% to see P1(x) in a more usual form:
sym2poly(P1)

% to calculate P1(7)
subs(P1,x,7)

% to convert into a decimal:
double(subs(P1,x,7))

% to check answer: TODO FIX
c = lipdata([6 8],log10([6 8]))
polyval(c,7)

%----------------------------------
% Exercise 2.4, Question 1(b)
x2 = 9 
y2 = log10(x2)

L0 = (x-x1)*(x-x2)/((x0-x1)*(x0-x2))
L1 = (x-x0)*(x-x2)/((x1-x0)*(x1-x2))
L2 = (x-x0)*(x-x1)/((x2-x0)*(x2-x1))
% calculate P2(x):
P2 = y0*L0 + y1*L1 +y2*L2
sym2poly(P2)
double(subs(P2,x,7))
% to check: TODO FIX
c= lipdata([6 8 9 ],log10([6 8 9]))
polyval(c,7)

%----------------------------------
% Exercise 2.4, Question 5(a)
x0 = 0
x1 = 1
x2 = 2

y0 = exp(x0)
y1 = exp(x1)
y2 = exp(x2)

L0 = (x-x1)*(x-x2)/((x0-x1)*(x0-x2))
L1 = (x-x0)*(x-x2)/((x1-x0)*(x1-x2))
L2 = (x-x0)*(x-x1)/((x2-x0)*(x2-x1))

P2 = y0*L0 + y1*L1 +y2*L2
sym2poly(P2)
double(subs(P2,x,7))

c= lipdata([0 1 2 ],exp([0 1 2]))
polyval(c,7)

% plotting a graph for Question 5:
x= -0.5:0.001:2.5;
y = exp(x); plot(x,y);
P2 = 1.4762*x.^2+0.2420*x +1;
hold on; plot(x,P2,'r--')
xlabel('x values')
ylabel('y values')
plot(0,exp(0),'x')
plot(1,exp(1),'x')
plot(2,exp(2),'x')
plot(x,abs(y-P2))
