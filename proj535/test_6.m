name = '4.2.03';
%name = 'house';
im = imread(sprintf('misc/%s.tiff',name));
gr = rgb2gray(im);
[H,W] = size(gr);
gr_scaled = 2*double(gr)/255.-1;
gr_scaled_clean = gr_scaled;


n_basis = 4;
tile_size = 16;



[B_clean,cs_clean] = compress_image(gr_scaled_clean, n_basis, tile_size);
B_mirror = [fliplr(B_clean),B_clean];
B_mirror = [B_mirror; flipud(B_mirror)];
B_mirror = B_mirror((H-0.5*tile_size):end-0.5*tile_size-1,(W-0.5*tile_size):end-0.5*tile_size-1);
imshow([gr_scaled,B_clean,B_mirror],[]);

tester = imtranslate(gr_scaled_clean,[128 128]);
