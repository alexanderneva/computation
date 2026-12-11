%%% Return coefficients of compressed image, assuming image is scaled to [-1,1]
function [B,cs] = compress_image (img, n_basis, tile_size)
  [H,W] = size(img);
  tile_x = H/tile_size;
  N = tile_size;
  X = chebyshev_design(N,n_basis);
  tiles = reshape(img, tile_size,tile_x,tile_size,tile_x);
  tiles = permute(tiles,[1 3 2 4]);
  B = tiles;
  imfits_0 = zeros(N,N,tile_x,tile_x);
  cs = zeros(n_basis,n_basis,tile_x,tile_x);

  for i=1:tile_x
    for j=1:tile_x
      c = X'*tiles(:,:,i,j)*X;
      cs(:,:,i + (j - 1) * tile_x) = c;
      fit = X*c*X';
      imfits_0(:,:,i,j) = fit;
    end
  end

  imfits_0 = permute(imfits_0,[1 3 2 4]);
  B = reshape(imfits_0,H,W);
end

