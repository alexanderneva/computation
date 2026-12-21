pkg load image;
pkg load signal;
%name = '4.2.03';
%name = 'boat.512'
name = 'house';
im = imread(sprintf('misc/%s.tiff',name));
gr = rgb2gray(im);
%gr = im;
gr_scaled = 2*double(gr)/255.-1;
gr_rescaled = (255/2).*(gr_scaled+1);


n_basis = 8;
tile_size = 8;
tile_x = size(gr,1)/tile_size;
N = tile_size;
x = linspace(0,1,N);

k = (0:N-1)';
theta = (2*k+1)*pi/(2*N);
x = cos(theta);

X_1 = zeros(N,n_basis);
X_2 = zeros(N,n_basis);
for j=1:n_basis
  X_1(:,j) = chebyshev(j-1,x);
  X_2(:,j) = chebyshev(j-1,x);
end
X_1(:,1) = X_1(:,1)/sqrt(N);
X_1(:,2:end) = X_1(:,2:end)/sqrt(N/2);


fl = reshape(gr_scaled, tile_size,tile_x,tile_size,tile_x);
fl = permute(fl,[1 3 2 4]);
fits = zeros(tile_size,tile_size,tile_x,tile_x);
cs = zeros(n_basis,n_basis,tile_x^2);
for i=1:tile_x
  for j=1:tile_x
      c = X_1'*fl(:,:,i,j)*X_1;
      cs(:,:,k = i + (j - 1) * tile_x) = c;
      imfit = X_1*c*X_1';
    fits(:,:,i,j) = imfit;
  end
end

fig = figure('Units', 'inches', 'Position', [1, 1, 10, 5.2], 'Color', 'w');
set(fig, 'PaperPositionMode', 'auto');

fits = permute(fits,[1 3 2 4]);
fits = reshape(fits,512,512);
montage([gr_scaled,fits],"DisplayRange",[]);
title(sprintf('Image %s \n Deg: %d Tile Size: %d',name,n_basis, tile_size));
print(fig, sprintf('presentation/figures/%s_d%d_t%d.png',name,n_basis,tile_size)...
,'-dpng','-r300');

fits = (255/2).*(fits+1);


c_norms = zeros(0,tile_x^2);
for i=1:tile_x^2;
  c_norms(i) = norm(cs(:,:,i),'fro');
end

disp(sprintf('Image %s',name));
disp(sprintf('Image norm per tile size %d',norm(gr_rescaled,'fro')./(tile_x^2)));
disp(sprintf('Average c norm across tiles \n %d',mean(c_norms)))
disp('MSE and PSNR')
[mse, ps]= psnr(fits,gr_rescaled);
mse
ps
disp('R square')
rsquare(fits,gr_rescaled)

