function y = chebyshev_mc (N);
  %% generate N nodes from the inverse CDF of the weight function
  U = rand(N,1);
  y = cos(pi*(1-U));
end


