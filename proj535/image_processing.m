im = imread('misc/house.tiff');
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




n_basis_global = 5;
%% global fit
N = size(gr,1);
X_1 = zeros(N,n_basis_global);
X_2 = zeros(N,n_basis_global);
x = linspace(0,1,N);
y = linspace(0,1,N);
tprod = zeros(N,n_basis_global^2);
for j=1:n_basis_global
  X_1(:,j) = chebyshev(j-1,x);
  X_2(:,j) = chebyshev(j-1,y);
endfor
for i=1:n_basis_global
  for j=1:n_basis_global
    col = n_basis_global*(i-1) + j;
    tprod(:,col) = X_1(:,i).*X_2(:,j);
 endfor
endfor
c = tprod \ gr_scaled;
fit_global = tprod*c;


n_basis = 15;
tile_size = 32;
tile_x = size(gr,1)/tile_size;
N = tile_size;
tprod = zeros(N,n_basis^2);
X_1 = zeros(N,n_basis);
X_2 = zeros(N,n_basis);
x = linspace(0,1,N);
y = linspace(0,1,N);
for j=1:n_basis
  X_1(:,j) = chebyshev(j-1,x);
  X_2(:,j) = chebyshev(j-1,y);
endfor
for i=1:n_basis
  for j=1:n_basis
    col = n_basis*(i-1) + j;
    tprod(:,col) = X_1(:,i).*X_2(:,j);
 endfor
endfor

fl = reshape(gr_scaled, tile_size,tile_x,tile_size,tile_x);
fl = permute(fl,[1 3 2 4]);
%fl = reshape(fl,128,128,16);

fits = zeros(tile_size,tile_size,tile_x,tile_x);
for i=1:tile_x
  for j=1:tile_x
    c = tprod \ fl(:,:,i,j);
    imfit = tprod*c;
    fits(:,:,i,j) = imfit;
  end
end
use_filter = 0;
fig = figure('Units', 'inches', 'Position', [1, 1, 10, 5.2], 'Color', 'w');
set(fig, 'PaperPositionMode', 'auto');
subplot(1,3,1)
hold on;
imshow((gr_scaled+1)./2);
title("Grayscale image");
subplot(1,3,2)
imshow((fit_global+1)./2);
title(sprintf("Global fit Deg: %d",n_basis_global));
fits = permute(fits,[1 3 2 4]);
fits = reshape(fits,512,512);
if (use_filter==1)
  sharp = [0,-1,0,-1,5,-1,0,-1,0];
  box_fil = ones(8,8)./64;
  gaussian = 1/16 .*[1, 2, 1; 2, 4, 2; 1, 2, 1];
  fits = conv2(fits,box_fil,"same");
  fits = conv2(fits,sharp,"same");
  fits = conv2(fits,gaussian,"same");
  end
subplot(1,3,3)
imshow((fits+1)./2);
title(sprintf("Tiled chebyshev deg %d tile size %d \n Filterered: %d",...
n_basis,...
tile_size,use_filter));
print(fig, sprintf('figures/image_deg_%d_tile_%d_filter_%d',...
n_basis,tile_size,use_filter),'-dpng','-r300');
%close fig;




%alpha = 0.25;
%combo = alpha.*fit_global + (1-alpha).*fits;
%imshow(combo);


%gr_scaled_filtered = conv2(gr_scaled,f,'same');

%c = tprod \ gr_scaled;


%imfit = tprod*c;
%subplot(2,2,4);
%imshow(imfit,[]);
%title(sprintf('Chebyshev fit %d',n_basis));

