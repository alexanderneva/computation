function y = inv_affine(I,J,t)
  %%% Given an interval J, return y(t) in I
  a = I(1);
  b = I(end);
  c = J(1);
  d = J(end);
  y = a + (b-a)/(d-c)*(t-c);
end

