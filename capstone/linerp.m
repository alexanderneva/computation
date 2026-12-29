function y = linerp(x,t)
  %t = linspace(0,1,n_sample);
  b = x(end);
  a = x(1);
  y = a*(1-t)+ b*t;
end

