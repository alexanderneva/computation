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

down_sample_image = gr_scaled(1:down_sample_rate:im_size,1:down_sample_rate:im_size);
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
%gaussian = 1/16 .*[1, 2, 1; 2, 4, 2; 1, 2, 1];
%imshow(imfits_0,[]);
%
%filtered = conv2(imfits_0,f,'valid');
%imshow(filtered,[]);
%montage([resize(imfits_0,size(filtered)),filtered],'DisplayRange',[]);
%fig = figure('Units', 'inches', 'Position', [1, 1, 10, 5.2], 'Color', 'w');
%set(fig, 'PaperPositionMode', 'auto');
montage([down_sample_image,imfits_0],'DisplayRange',[]);
%title(sprintf("Down Sampled Image Rate %d \n Tile Size %d Chebyshev deg %d ",...
%down_sample_rate,tile_size,n_basis));
%print(fig,sprintf('figures/down_sampled_image_%s_rate_%d.png',name,down_sample_rate'),'-dpng',...
%'-r300');
%imfits = imfits_0;
%down_sample_rate = 2;
%N_sam = 2*N / down_sample_rate;
%S = (1-sinc(x(1:down_sample_rate:N)))*(1-sinc(x(1:down_sample_rate:N)))';
%S = S./sum(S(:));

%seg = imfits(tile_size-N_sam+1:tile_size+N_sam,1:im_size);
%drop_in = conv2(seg,f,"same");
%imfits(tile_size-N_sam+1:tile_size+N_sam,1:im_size) = drop_in;
%imshow(imfits,[]);
%seg_2 = imfits (1:im_size,tile_size-N_sam+1:tile_size+N_sam-1);
%drop_in_2 = conv2(seg_2,f,"same");
%imfits(1:im_size,tile_size-N_sam+1:tile_size+N_sam-1) = drop_in_2;
%imshow(imfits,[]);

%ims = zeros(512,512,1,8);

%for j=1:7
  %down_sample_rate = 2^j;
  %S = (1-sinc(x(1:down_sample_rate:N)))*(1-sinc(x(1:down_sample_rate:N)))';
  %S = S./sum(S(:));
  %N_sam = 2*N / down_sample_rate;
  %imfits_1 = imfits_0;
 % seg = imfits_1(1+tile_size-N_sam:tile_size+N_sam,1:im_size);
%  disp(size(seg))
%  drop_in = conv2(seg,S,"valid");
%  drop_in = drop_in(1:N_sam,1:N_sam);
%  imfits_1(1+tile_size-N_sam:tile_size+N_sam,1:im_size) = drop_in;
  %imshow(imfits,[]);
  %imfits_2 = imfits_0
  %seg_2 = imfits_2 (1:im_size,tile_size-N_sam+1:tile_size+N_sam);
  %drop_in_2 = conv2(seg_2,S,"valid");
  %drop_in_2 = drop_in_2(1:N_sam,1:N_sam);
  %imfits_2(1:im_size,tile_size-N_sam:tile_size+N_sam-1) = drop_in_2;

%  end







