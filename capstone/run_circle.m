N=64;
n_basis = 32;

%test = M(1:25:end,1:25:end,:);
%rs = [1,0.5,0.25];
%srs = [1,0.5,0.25];
rs=[1];
%rs = [0.25,0.5,1];
field = give_circle(rs,N);

sampler = chebyshev_hist_mask(N);
mask = sampler'*sampler;
bell = 1/16*[1,3,3,1]'*[1,3,3,1];
cubic_b = 1/64 * [1,4,6,4,1]'*[1,4,6,4,1];
%imshow(field(1:32,31:end))
X = chebyshev_design(N,n_basis);
C = X'*(field.*mask)*X;
imshow([field,field.*mask;X*C*X',filter2(bell,X*C*X',"same")])
