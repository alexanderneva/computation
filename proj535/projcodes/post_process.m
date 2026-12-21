pkg load image;
%name = '4.2.03';
name = 'house';
im = imread(sprintf('misc/%s.tiff',name));
gr = rgb2gray(im);
[H,W] = size(gr);
%gr_scaled = 2*double(gr)/255.-1;
gr_scaled = double(gr) - 128;
gr_scaled_clean = gr_scaled;


n_basis = 8;
tile_size = 32;


[B_clean,cs_clean] = compress_image(gr_scaled_clean, n_basis, tile_size);
B_clean = B_clean + 128;
%B_mirror = [fliplr(B_clean),B_clean];
%B_mirror = [B_mirror; flipud(B_mirror)];
%B_mirror = B_mirror((H-0.5*tile_size):end-0.5*tile_size-1,(W-0.5*tile_size):end-0.5*tile_size-1);
%imshow([gr_scaled,B_clean,B_mirror],[]);

%tester = imtranslate(gr_scaled_clean,[128 128]);

tile_x = H / tile_size;
slices = zeros(H,W);
offset = 5;
sd = 1.5;
fil = fspecial("gaussian",[tile_size tile_size],sd);
for i=1:tile_x
   slices(:,tile_size*(i-1)+1:i*tile_size)= imfilter(circshift(B_clean,[0,1-tile_size*(i-1)+offset])(:,1:tile_size),fil,"symmetric");
   slices(tile_size*(i-1)+1:i*tile_size,:)= imfilter(circshift(B_clean,[1-tile_size*(i-1)+offset,0])(1:tile_size,:),fil,"symmetric");
end

fig = figure('Units', 'inches', 'Position', [1, 1, 10, 5.2], 'Color', 'w');
set(fig, 'PaperPositionMode', 'auto');
imshow(slices,[])
title(sprintf('Image %s Tile %d deg %d \nPost-process gaussian filter of %d x %d, sd %d',...
name,tile_size,n_basis,tile_size,tile_size,sd))
print(fig, sprintf('report/figures/%s_post_process_offset_%d_D%d_T%d.png',...
name,...
offset,n_basis,tile_size)...
,'-dpng','-r300');



