function y = lagrange(f,grid,x)
  y=0;
  N = numel(grid);
  for i=1:N
    num = 1;
    point_k = grid(i);
    grid_k = grid([1:i-1, i+1:N]);
    for j = 1:N-1
      num = num.*(x-grid_k(j))./(point_k-grid_k(j));
    endfor
    y = y + f(i)*num;
  endfor
end
