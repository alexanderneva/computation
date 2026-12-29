function y= bilerp(A)
  %% bilinear interpolate an array along chebyshev nodes
  [H,W] = size(A);
  y = zeros(H,W);
  for j=1:W
    y(:,j) = linerp_line(A(:,j));
  endfor
  for i=1:H
    y(i,:) = linerp_line(y(i,:));
  endfor
end

