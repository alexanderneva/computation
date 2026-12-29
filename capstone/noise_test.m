pkg load image;
pkg load signal;
%name = '4.2.03';
%name = 'boat.512';
name = 'house';
im = imread(sprintf('misc/%s.tiff',name));
[N,W]=size(im);
if (strcmp(name,'boat.512'))
  gr = im;
else
  gr = rgb2gray(im);
end
gr_clean = gr;

gr_clean = double(gr_clean);

gr_scaled = double(gr)-128;

%%Adding Gaussian noise at level alpha
add_noise=1;
alpha = 0.125;
rng(23);
if add_noise ==1
  noise = alpha.*(128+sqrt(255)*randn(size(gr_scaled)));
  gr_scaled = gr_scaled + noise;
  noise_energy = noise(:)'*noise(:);
else
  alpha =0;
  noise_energy = 0;
end

masked = 0;
filtered = 1;

n_basis = 16;
tile_size = 64;
tile_x = N / tile_size;
[fits,cs] = compress_image(gr_scaled,n_basis,tile_size,masked,filtered);
%imfit = zeros(size(fits));
%for i=1:tile_x
%  for j=1:tile_x
%      c = X_1'*fits(:,:,i,j)*X_1;
%      %cs(:,:,k = i + (j - 1) * tile_x) = c;
%      imfit = X_1*c*X_1';
%    fits(:,:,i,j) = imfit;
%  end
%end

fits = fits + 128;
gr_scaled = gr_scaled + 128;
fig = figure('Units', 'inches', 'Position', [1, 1, 10, 5.2], 'Color', 'w');
set(fig, 'PaperPositionMode', 'auto');

%fits = permute(fits,[1 3 2 4]);
%fits = reshape(fits,512,512);
montage([gr_clean,gr_scaled,fits],"DisplayRange",[]);
title(sprintf('Image %s \n Deg: %d Tile Size: %d \n Noise: %d Level: %d Masked: %d Filtered: %d',...
name,n_basis, tile_size,add_noise,alpha,masked,filtered));
print(fig, sprintf('figures/report_%s_d%d_t%d_noise_%d_alpha%d_masked_%d_filterd_%d.png',...
name,n_basis,tile_size,add_noise,alpha,masked,filtered)...
,'-dpng','-r300');



c_norms = zeros(0,tile_x^2);
for i=1:tile_x^2;
  c_norms(i) = norm(cs(:,:,i),'fro').^2;
end

gr_clean_energy = gr_clean(:)'*gr_clean(:)
disp(sprintf('Image %s',name));
disp('MSE and PSNR')
[mse, ps]= psnr(fits,gr_clean);
mse
ps
disp('R square')
rsquare(fits,gr_clean)
disp(sprintf('Image Energy per tile %d',log10(gr_clean_energy./tile_x)));
disp(sprintf('Average c energy across tiles \n %d',log10(mean(c_norms))))
disp(sprintf('log10 c energy per degree p^2 \n %d',log10(sum(c_norms(:))/n_basis^2)))
disp(fprintf('log10 Noise energy per tile %d',log10(noise_energy./tile_x)));

disp(fprintf('Energy Compaction Ratio %d',sum(c_norms(:)/gr_clean_energy) ));

%log10(noise_energy)

%disp(sprintf('Decibel c energy per degree p^2 \n %d',log10(sum(c_norms(:))/n_basis^2)))


%norm(reshape(cs,8*64,8*64),'fro')
%norm(reshape(cs,8*64,8*64),'fro') / tile_size
%norm(reshape(cs,8*64,8*64),'fro') / tile_size^2

