function y = window(t,r)
  y = zeros(size(t));
  id1 = (t >= -1) & (t < -1+r);
  y(id1) = sin(pi/(2*r) * (t(id1) + 1));
  id2 = (t >= -1+r) & (t <= 1-r);
  y(id2) = 1;
  id3 = (t > 1-r) & (t <= 1);
  y(id3) = sin(pi/(2*r) * (1 - t(id3)));
  t(t==0)=1;
  %y = sin(pi/(2*r)*t)./(pi/(2*r).*t);
  %y = sqrt(2*r)*exp(-pi/(2*r)*(t).^2);
  id4 = (t >= -1) & (t<=0);
  id5 = (t>=0) & (t<=1);
  %y(id4) = t(id4);
  %y(id5) = -t(id5);
  %y(id1) = t(id1);
  %y(id3) = -t(id3);
  %y=1;
end
