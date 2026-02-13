xp = linespace(-1,1,5)
c = lipfun(xp,'trig1')
x = -1:0.01:1; y=sin(x)
yp = polyval(c,x);
plot(x,abs(yp-y))