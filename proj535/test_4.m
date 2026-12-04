N = 100;
t = linspace(-1,1,N);
X = 3*randn(N,1);
xmin = min(X, [], 1);
xmax = max(X, [], 1);

x_scaled = 2 .* (X - xmin) ./ (xmax - xmin) - 1;
num_basis = 20;
A = zeros(N,num_basis);
for (i=0:num_basis-1)
  if (i==0)
    A(:,i+1) = 1;
  elseif (i==1)
    A(:,i+1) = t;
  else
    A(:,i+1) = (1 / (i+1)) .* ((2*i+1).*t'.*A(:,i) - i*A(:,i-1));
  endif
end

tprod = A;

c = tprod \ x_scaled;

fit = tprod*c;

fit = (xmax-xmin).*(fit + 1)./2 + xmin;

%plot(t,X(:,1));
%hold on ;
%plot(t,fit(:,1));








