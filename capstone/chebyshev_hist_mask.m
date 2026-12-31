function y = chebyshev_hist_mask(N)
  %% Count the amount of points within (n,n+1) with hist, return 1/count
  % at each index
  x = affine([-1,1],[1,N],chebyshev_nodes(N));
  y = hist(x,N);
  y(y>0) = 1./y(y>0);
end

