r=0;
for r=0:0.2:1
  hold on;
N=3;
p=3;
shift = 20;
num_samples=500;
x = linspace(0,N,num_samples);
X = chebyshev_design(num_samples,p);
bounds_1 = [-r,N/2 + r];
bounds_2 = [(N/2)-r,N+r];
window_space_1 = @(x) affine(bounds_1,[-1,1],x);
window_space_2 = @(x) affine(bounds_2,[-1,1],x);

signa = sin(pi*x/3)+0.01*randn(size(x));

id1 = 1:(num_samples/2);
segment = [x(1:num_samples/2+shift)(:),x(num_samples/2-shift+1:end)(:)];
%signa_segment = reshape(signa,num_samples/2,2);
signa_segment = [signa(1:250+shift)(:),signa(250-shift+1:end)(:)];
masked_1 = signa_segment(:,1).*window(window_space_1(segment(:,1)),r);
masked_2 = signa_segment(:,2).*window(window_space_2(segment(:,2)),r);
c_0 = X \ signa';
X_2 = chebyshev_design(num_samples/2+shift,p)
c = blkdiag(X_2,X_2) \ [masked_1;masked_2];
fit = blkdiag(X_2,X_2)*c;
cut = [fit(1:size(fit,1)/2),fit(end-size(fit,1)/2+1:end)];
blocks = [segment(:),cut(:)];
plot(max(diff(cut)))
end
%hold on;
%plot(x,signa)
%plot(x,signa,'LineWidth',1);
%plot(x,window(window_space_1(x),r));
%plot(x,window(window_space_2(x),r));
%plot(x(id1),signa(id1).*window(window_space_1(x(id1)),r));
%plot(x(id2),signa(id2).*window(window_space_2(x(id2)),r));
%plot(x,X*c_0);
%plot(segment(:,1),X_2*c(1:3));
%plot(segment(:,2),X_2*c(4:end));
%plot(x(id1),window(window_space_1(x(id1)),r));
%plot(x(id2),window(window_space_1(x(id1)),r));

%%hold on;
%i = 1:N
%%for k = 0:N-1
%%plot(x,window(x,r))
%%end
