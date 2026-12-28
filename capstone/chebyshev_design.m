function X = chebyshev_design (N,n_basis);
  X = zeros(N,n_basis);
  k = (0:N-1)';
  theta = (2*k+1)*pi/(2*N);
  x = -cos(theta);
  X(:,1) = ones(N,1);
  if n_basis >= 1
    X(:,2) = x;
  if n_basis >=2
    for j=1:n_basis-2
      X(:,j+2) = 2*x.*X(:,j+1) - X(:,j);
    end
  end
  X(:,1) = X(:,1)/sqrt(N);
  X(:,2:end) = X(:,2:end)/sqrt(N/2);
  for j=1:n_basis
  X(:,j)=X(:,j).*window(x);
end
end

