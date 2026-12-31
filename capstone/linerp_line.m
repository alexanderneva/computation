function y = linerp_line(x)
  l = length(x);
  y = zeros(1,l);
  nodes = chebyshev_nodes(l);
  affine_nodes = affine([-1,1],[1,l],nodes);
  for j=1:l-1
    y(j)=linerp([x(j),x(j+1)],affine_nodes(j)-floor(affine_nodes(j)));
  endfor
  y(end) = linerp([x(end-1),x(end)],affine_nodes(end)-floor(affine_nodes(end)));
end


