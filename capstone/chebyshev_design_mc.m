function [basis,tnodes] = chebyshev_design_mc(N,p)
  %% evaluate polynomials on randomly sampled nodes according to the
  %% Chebyshev distribution
  tnodes = sort(chebyshev_mc(N));
  basis = zeros(N,p);
  basis(:,1) = ones(N,1);
  basis(:,2) = tnodes(:);
  for j=2:p-1
    basis(:,j+1)= (2.*tnodes(:).*basis(:,j) - basis(:,j-1));
  end
end

