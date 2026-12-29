function y = chebyshev_nodes(N)
  %% return N chebyshev nodes
  k=0:N-1';
  y = -cos(pi*(2*k+1)/(2*N));
end

