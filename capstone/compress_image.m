%%% Return coefficients of compressed image, as well as reassembled tile fits
function [B,cs] = compress_image (img, n_basis, tile_size,masked,filtered)
  [H,W] = size(img);
  if masked==1
    mask_1 = chebyshev_hist_mask(H);
    mask_2 = mask_1'*mask_1;
    img = img.*mask_2;
  endif
  tile_x = H/tile_size;
  N = tile_size;
  X = chebyshev_design(N,n_basis);
  tiles = reshape(img, tile_size,tile_x,tile_size,tile_x);
  tiles = permute(tiles,[1 3 2 4]);
  B = tiles;
  imfits_0 = zeros(N,N,tile_x,tile_x);
  cs = zeros(n_basis,n_basis,tile_x*tile_x);
  circle_mask =give_circle(1,N);
  for j=1:tile_x
    for i=1:tile_x
      c = X'*(circle_mask.*tiles(:,:,i,j))*X;
      cs(:,:,i + (j - 1) * tile_x) = c;
      fit = X*c*X';
      imfits_0(:,:,i,j) = fit;
    end
  end

%    for j=1:tile_x
%      for i=1:tile_x
%        imfits_0(:,:,i,j) = filter2(cubic_b,imfits_0(:,:,i,j),"same");
%      endfor
%    endfor
%  endif
  imfits_0 = permute(imfits_0,[1 3 2 4]);
  B = reshape(imfits_0,H,W);
    if filtered ==1
    cubic_b = 1/256 * [1,4,6,4,1]'*[1,4,6,4,1];
    B = filter2(cubic_b,B,"same");
  endif

end

