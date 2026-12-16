pkg load image;
name = '4.2.03';
%name = 'house';
im = imread(sprintf('misc/%s.tiff',name));
gr = rgb2gray(im);
gr_scaled = double(gr)-128;

[H,W] = size(gr_scaled);
n_basis = 4;
tile_size = 16;
down_sample_rate = 8;
down_sample_size = H / down_sample_rate;
gr_scaled_clean = gr_scaled;

down_sample_image = gr_scaled(1:down_sample_rate:H,1:down_sample_rate:W);
%gr_scaled_clean = gr_scaled_clean(1:down_sample_rate:im_size,1:down_sample_rate:im_size);
tile_x = down_sample_size/tile_size;
[B,cs] = compress_image(down_sample_image,n_basis,tile_size);
B = B+128;
down_sample_image = down_sample_image+128;

fig = figure('Units', 'inches', 'Position', [1, 1, 10, 5.2], 'Color', 'w');
set(fig, 'PaperPositionMode', 'auto');
montage([down_sample_image,B],'DisplayRange',[0,255]);
title(...
sprintf("Image %s, Down Sampled Image Rate %d \n Tile Size %d Chebyshev deg %d ",...
name,down_sample_rate,tile_size,n_basis));
print(fig, sprintf('report/figures/%s_D%d_T%d_DR%d.png',name,...
n_basis,tile_size,down_sample_rate)...
,'-dpng','-r300');
