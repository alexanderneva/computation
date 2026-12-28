function y = circle (r,x,x0)
  if norm(x-x0,2) <= r
    y=1;
  else
    y=0;
  endif
end




