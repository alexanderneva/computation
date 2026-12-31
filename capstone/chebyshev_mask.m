function y = chebyshev_mask(N)
  %%% build chebyshev sampler mask
  y = zeros(1,N);
  y(round(affine([-1,1],[1,N],chebyshev_nodes(N))-0.5))=1;
end

