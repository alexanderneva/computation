function y = window(t)
  r = 1;
  y = zeros(size(t));
  id1 = (t >= -1) & (t < -1+r);
  y(id1) = sin(pi/(2*r) * (t(id1) + 1));
  id2 = (t >= -1+r) & (t <= 1-r);
  y(id2) = 1;
  id3 = (t > 1-r) & (t <= 1);
  y(id3) = sin(pi/(2*r) * (1 - t(id3)));
end
