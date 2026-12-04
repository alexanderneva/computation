rho = 2;
s_1 = 0.5;
s_2 = 1;
A = [s_1^2, rho^2; rho^2, s_2^2];

K = zeros(4);
for i=1:4
  for j=1:4
    K(i,j) = exp(-0.5 .*([i-4,j-4]*inv(A)*[i-4,j-4]'));
  endfor
endfor

%imshow(K,[]);

im = imread(sprintf('misc/boat.512.tiff'));
%imshow(im,[]);

f = @(x) -1*(x<0)+(x>0);

N = 30;
w = zeros(N);
for i=0:N-1
  for j=0:N-1
    w(i+1,j+1) = f(2^i-j);
  endfor
endfor

N = 512;
x = linspace(0,1,N);
k = (0:N-1)';
theta = (2*k+1)*pi/(2*N);
x = cos(theta);
deg = 3;
T = zeros(N,N,deg);
X = zeros(N,deg);
for i=1:deg
  X(:,i) = chebyshev(i-1,x);
end
X(:,1) = X(:,1) ./ sqrt(N);
X(:,2:end) = X(:,2:end) ./ sqrt(N/2);
for i=1:deg
  y = hermite(i-1,x);
  if i==1
    y = y./sqrt(N);
  else
    y = y ./sqrt(N/2);
  endif
  T(:,:,i)= y*y';
end

%montage(reshape(T.*dub,N,N,1,deg));
dub_scaled = 2.*dub./255 -1;
c = X'*dub_scaled*X;
fit = X*c*X';

fit_scaled = fit;

montage([dub_scaled,fit_scaled],'DisplayRange',[])







