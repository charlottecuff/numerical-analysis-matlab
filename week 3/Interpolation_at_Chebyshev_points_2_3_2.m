xp = linspace(-1,1,5)
% xp = [-0.9511 -0.5878 0 0.5878 0.9511]
c = lipfun(xp,'trig1')
x = -1:0.01:1; y=sin(x)
yp = polyval(c,x);
plot(x,abs(yp-y))

% this is used to find the coeffienctnts of the Chebyshev
n=3; c= cheby(n+1)
r=sort(roots(c))
a=1; b=2;
chebpts=(r*(b-a)+a+b)/2

%--------------------
%Example 2.6

lipc1 = lipfun(chebpts,'f7')

x=1:0.01:2; y=log(x)
yp1 = polyval(lipc1,x)
subplot(211); plot(x,abs(yp1-y))

lipc2 = lipfun(linspace(1,2,4),'f7')
x=1:0.01:2; y=log(x);
yp2 = polyval(lipc2,x);
subplot(212); plot(x,abs(yp2-y))
