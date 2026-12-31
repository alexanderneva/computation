function basis = chebyshev_design (N,p);
  basis = zeros(N,p);
  tnodes = chebyshev_nodes(N);
  basis(:,1) = ones(N,1);
  basis(:,2) = tnodes(:);
  for j=2:p-1
    basis(:,j+1)= (2.*tnodes(:).*basis(:,j) - basis(:,j-1));
  end
  basis(:,1) = basis(:,1)/sqrt(N);
  basis(:,2:end) = basis(:,2:end)/sqrt(N/2);
end

