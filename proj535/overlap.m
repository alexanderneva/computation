name = '4.2.03';
%name = 'house';
im = imread(sprintf('misc/%s.tiff',name));
gr = rgb2gray(im);
gr_scaled = 2*double(gr)/255.-1;
%fig = figure();
%subplot(2,2,1);
%imshow(im);
%subplot(2,2,2);
%imshow(gr);

f = [0,1,0;1,-4,1;0,1,0];

%subplot(2,2,3);
%imshow(conv2(gr,f));

chebyshev_nodes = 1;
full_kron = 0;
im_size = size(gr_scaled,1);
n_basis = 4;
tile_size = 16;
down_sample_rate = 1;
down_sample_size = im_size / down_sample_rate;
gr_scaled_clean = gr_scaled;
gr_scaled = [fliplr(gr_scaled),gr_scaled];
gr_scaled = gr_scaled(:,(im_size-tile_size):end-tile_size-1);
down_sample_image = gr_scaled(1:down_sample_rate:im_size,1:down_sample_rate:im_size);
gr_scaled_clean = gr_scaled_clean(1:down_sample_rate:im_size,1:down_sample_rate:im_size);
tile_x = down_sample_size/tile_size;
N = tile_size;
x = linspace(0,1,N-1);

N_f = max(tile_size/2,tile_x);
f = bincoeff( N_f,0:N_f-1);
f = f'*f;
f = f./sum(f(:));
if (chebyshev_nodes==1)
  k = (0:N-1)';
  theta = (2*k+1)*pi/(2*N);
  x = cos(theta);
end
tprod = zeros(N,n_basis^2);
X_1 = zeros(N,n_basis);
X_2 = zeros(N,n_basis);
%y = linspace(0,1,N);
%k = (0:N-1)';
%theta = (2*k+1)*pi/(2*N);
%x = cos(theta);
for j=1:n_basis
  X_1(:,j) = chebyshev(j-1,x);
  X_2(:,j) = chebyshev(n_basis-j,x);
end
X_1(:,1) = X_1(:,1)/sqrt(N);
X_1(:,2:end) = X_1(:,2:end)/sqrt(N/2);
X_2(:,end) = X_2(:,end)/sqrt(N);
X_2(:,1:end-1) = X_2(:,1:end-1)/sqrt(N/2);
P = eye(tile_size/2);
P = [P,P;P,flip(P)];
tiles = reshape(down_sample_image, tile_size,tile_x,tile_size,tile_x);
tiles = permute(tiles,[1 3 2 4]);
imfits_0 = zeros(N,N,tile_x,tile_x);
for i=1:tile_x
  for j=1:tile_x
    c = (X_1)'*tiles(:,:,i,j)*(X_1);
    fit = (X_1)*c*(X_1)';
    imfits_0(:,:,i,j) = fit;
  end
end

imfits_0 = permute(imfits_0,[1 3 2 4]);
imfits_0 = reshape(imfits_0,im_size/down_sample_rate,im_size/down_sample_rate);
montage([down_sample_image,imfits_0],'DisplayRange',[]);
title(sprintf("Down Sampled Image Rate %d \n Tile Size %d Chebyshev deg %d ",...
down_sample_rate,tile_size,n_basis));
