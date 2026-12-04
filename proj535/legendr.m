function P = legendr (n,x)
  if (n==0)
    P=ones(numel(x),1);
  elseif (n==1)
    P = x;
  else
    P = (1 / n) .* ((2*n-1).*x.*legendr(n-1,x) - (n-1)*legendr(n-2,x));
  end
end

