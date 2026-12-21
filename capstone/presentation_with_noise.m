pkg load image;
pkg load signal;
%name = '4.2.03';
%name = 'boat.512';
name = 'house';
im = imread(sprintf('misc/%s.tiff',name));
if (strcmp(name,'boat.512'))
  gr = im;
else
  gr = rgb2gray(im);
end
gr_clean = gr;
gr_clean = double(gr_clean);

gr_scaled = 2*double(gr)/255.-1;

%%Adding Gaussian noise at level alpha
add_noise=1;
alpha = 0.125;
rng(23);
if add_noise ==1
  noise = alpha.*randn(size(gr_scaled));
  gr_scaled = gr_scaled + noise;
  noise_energy = norm(noise,'fro');
else
  alpha =0;
  noise_energy = 0;
end

gr_rescaled = (255/2).*(gr_scaled+1);


n_basis = 8;
tile_size = 8;
[tile_x,tile_y] = size(gr_scaled);
tile_x = tile_x./tile_size;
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

fits = (255/2).*(fits+1);
fig = figure('Units', 'inches', 'Position', [1, 1, 10, 5.2], 'Color', 'w');
set(fig, 'PaperPositionMode', 'auto');

fits = permute(fits,[1 3 2 4]);
fits = reshape(fits,512,512);
montage([gr_clean,gr_rescaled,fits],"DisplayRange",[]);
title(sprintf('Image %s \n Deg: %d Tile Size: %d \n Noise: %d Level: %d',...
name,n_basis, tile_size,add_noise,alpha));
print(fig, sprintf('presentation/figures/report_%s_d%d_t%d_noise_%d_alpha%d.png',name,...
n_basis,tile_size,add_noise,alpha)...
,'-dpng','-r300');



c_norms = zeros(0,tile_x^2);
for i=1:tile_x^2;
  c_norms(i) = norm(cs(:,:,i),'fro');
end

disp(sprintf('Image %s',name));
disp(sprintf('Image norm per tile size %d',norm(gr_clean,'fro')./(tile_x^2)));
disp(sprintf('Average c norm across tiles \n %d',mean(c_norms)))

disp(fprintf('Noise energy per tile^2 %d',noise_energy./tile_x^2));
disp('MSE and PSNR')
[mse, ps]= psnr(fits,gr_clean);
mse
ps
disp('R square')
rsquare(fits,gr_clean)

noise_energy

disp(sprintf('c norm per square tile tiles \n %d',sum(c_norms(:))/tile_x))


norm(reshape(cs,8*64,8*64),'fro')
norm(reshape(cs,8*64,8*64),'fro') / tile_x
norm(reshape(cs,8*64,8*64),'fro') / tile_x^2

