function field = give_circle(r,N)
  %% return circlular mask of radius r in an NxN box
  rs=[r];
  x = linspace(-1,1,N);
[U,V] = meshgrid(x);
M = zeros(N,N,2);
M(:,:,1)=U;
M(:,:,2)=V;
field = zeros(N);
%rs = [0.25,0.5,1];
field = zeros(N);
for id = 1:length(rs)
  r=rs(id);

for j=1:N
  for i=1:N
    field(i,j)=field(i,j)+(-1)^(id-1)*(circle(r,reshape(M(i,j,:),2,1),[(1-r);(1-r)])+...
    circle(r,reshape(M(i,j,:),2,1),[-(1-r);(1-r)])+...
    circle(r,reshape(M(i,j,:),2,1),[-(1-r);-(1-r)])+...
    circle(r,reshape(M(i,j,:),2,1),[(1-r);-(1-r)]))/(4/2^(id-1));
    %disp(1-r)
  endfor
end
end
end


