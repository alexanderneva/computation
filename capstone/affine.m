function y = affine(I,J,t)
  %% map [a,b] to [c,d]
  a = I(1);
  b = I(end);
  c = J(1);
  d = J(end);
  y = (d-c)/(b-a)*t  + (b*c-a*d)/(b-a);
end

