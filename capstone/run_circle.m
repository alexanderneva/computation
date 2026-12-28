N=16;
k=0:N-1';
x = cos(pi*(2*k+1)/(2*N));
%x = linspace(-1,1,N);
[U,V] = meshgrid(x);
M = zeros(N,N,2);
M(:,:,1)=U;
M(:,:,2)=V;
field = zeros(N);
%test = M(1:25:end,1:25:end,:);
rs = [1,0.5,0.25];
%rs=[1];
%rs = [0.25,0.5,1];
for id = 1:length(rs)
  r=rs(id);

for j=1:N
  for i=1:N
    field(i,j)=field(i,j)+(-1)^(id-1)*(circle(r,reshape(M(i,j,:),2,1),[(1-r);(1-r)])+...
    circle(r,reshape(M(i,j,:),2,1),[-(1-r);(1-r)])+...
    circle(r,reshape(M(i,j,:),2,1),[-(1-r);-(1-r)])+...
    circle(r,reshape(M(i,j,:),2,1),[(1-r);-(1-r)]))/(4/2^(id-1));
    %disp(1-r)
  endfor
end
end

sampler = chebyshev_mask(N)
mask = sampler'*sampler
imshow([field,mask,field.*mask])
