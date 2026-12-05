%name = '4.2.03';
name = 'house';
im = imread(sprintf('misc/%s.tiff',name));
gr = rgb2gray(im);
gr_scaled = 2*double(gr)/255.-1;


bpp = 8 * file_bytes / (info.Width * info.Height);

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





n_basis_global = 10;
%% global fit
N = size(gr,1);
X_1 = zeros(N,n_basis_global);
X_2 = zeros(N,n_basis_global);
x = linspace(-1,1,N);
if (chebyshev_nodes==1)
  k = (0:N-1)';
  theta = (2*k+1)*pi/(2*N);
  x = cos(theta);
end
%y = linspace(0,1,N);
tprod = zeros(N,n_basis_global^2);
for j=1:n_basis_global
  X_1(:,j) = chebyshev(j-1,x);
  X_2(:,j) = chebyshev(j-1,x);
end
X_1(:,1) = X_1(:,1)/sqrt(N);
X_1(:,2:end) = X_1(:,2:end)/sqrt(N/2);
tprod = kron(X_1,X_1);
c = tprod \ gr_scaled(:);
fit_global = tprod*c;
fit_global = reshape(fit_global,N,N);

add_noise = 0; alpha = 0.2;
n_basis = 8;
tile_size = 32;
tile_x = size(gr,1)/tile_size;
N = tile_size;
x = linspace(0,1,N);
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
  X_2(:,j) = chebyshev(j-1,x);
end
X_1(:,1) = X_1(:,1)/sqrt(N);
X_1(:,2:end) = X_1(:,2:end)/sqrt(N/2);

if (full_kron==1)
  tprod = kron(X_1,X_1);
else
  for i=1:n_basis
    for j=1:n_basis
      col = n_basis*(i-1) + j;
      tprod(:,col) = X_1(:,i).*X_1(:,j);
    end
  end
endif


if add_noise ==1
  gr_scaled = gr_scaled + alpha.*randn(size(gr_scaled));
end

fl = reshape(gr_scaled, tile_size,tile_x,tile_size,tile_x);
fl = permute(fl,[1 3 2 4]);
%fl = reshape(fl,128,128,16);

fits = zeros(tile_size,tile_size,tile_x,tile_x);
for i=1:tile_x
  for j=1:tile_x
    if (chebyshev_nodes==1)
      c = X_1'*fl(:,:,i,j)*X_1;
      imfit = X_1*c*X_1';
    elseif (full_kron==1)
      c = tprod \ (fl(:,:,i,j)(:));
      imfit = tprod*c;
      imfit = reshape(imfit,tile_size,tile_size);
    else
      [Q,R] = qr(tprod);
      c = R \ (Q'*fl(:,:,i,j));
      imfit = R*c;
    end

    %% exploiting orthogonality of X_1
    %% full kronecker
    %%%row wise product
    %[Q,R] = qr(tprod);
    %c = R \ (inv(Q)*fl(:,:,i,j)(:));
%    gaussian = 1/16 .*[1, 2, 1; 2, 4, 2; 1, 2, 1];
%    conv2(imfit,gaussian,"same");
    fits(:,:,i,j) = imfit;
  end
end
use_filter = 0;
fig = figure('Units', 'inches', 'Position', [1, 1, 10, 5.2], 'Color', 'w');
set(fig, 'PaperPositionMode', 'auto');

if (use_filter==1)
  sharp = [0,-1,0,-1,5,-1,0,-1,0];
  box_fil = ones(8,8)./64;
  gaussian = 1/16 .*[1, 2, 1; 2, 4, 2; 1, 2, 1];
  fits = conv2(fits,box_fil,"same");
  fits = conv2(fits,sharp,"same");
  fits = conv2(fits,gaussian,"same");
end
%subplot(1,3,1)
%hold on;
%imshow((gr_scaled+1)./2);
%title("Grayscale image");
%subplot(1,3,2)
%imshow((fit_global+1)./2);
%title(sprintf("Global fit Deg: %d",n_basis_global));
fits = permute(fits,[1 3 2 4]);
fits = reshape(fits,512,512);
%subplot(1,3,3)
%imshow((fits+1)./2);
I = montage([gr_scaled,fits],"DisplayRange",[]);
imwrite(mat2gray(fits),"test.png", "Quality",75);
title(...
sprintf("Tiled chebyshev deg %d tile size %d \n Filterered: %d \n Chebyshev Nodes: %d",...
n_basis,...
tile_size,use_filter,chebyshev_nodes));
print(fig, sprintf('figures/image_%s_deg_%d_tile_%d_filter_%d_nodes_%d.png',...
name,n_basis,tile_size,use_filter,chebyshev_nodes),'-dpng','-r300');
%close fig;
%title(sprintf("Picture %s",name), "FontSize", 14, "FontWeight", "bold");

disp(sum(rmse(fits,gr_scaled)));
disp(norm(c));



%alpha = 0.25;
%combo = alpha.*fit_global + (1-alpha).*fits;
%imshow(combo);


%gr_scaled_filtered = conv2(gr_scaled,f,'same');

%c = tprod \ gr_scaled;


%imfit = tprod*c;
%subplot(2,2,4);
%imshow(imfit,[]);
%title(sprintf('Chebyshev fit %d',n_basis));

