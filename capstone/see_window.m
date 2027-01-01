r=0;
N=5;
p=8;
shift = 0;
num_samples=5000;
x = linspace(0,N,num_samples);
[X,tnodes] = chebyshev_design_mc(num_samples,p);
bounds_1 = [-r,N/2 + r];
bounds_2 = [(N/2)-r,N+r];
window_space_1 = @(x) affine(bounds_1,[-1,1],x);
window_space_2 = @(x) affine(bounds_2,[-1,1],x);

signa = cos(pi*x/2)+0.01*randn(size(x));

id1 = 1:(num_samples/2);
segment = [x(1:num_samples/2+shift)(:),x(num_samples/2-shift+1:end)(:)];
%signa_segment = reshape(signa,num_samples/2,2);
r_m = floor(num_samples/2)-shift+1;
r_p = floor(num_samples/2)+shift;
segment = [x(1:r_p)(:),x(r_m:end)(:)];
signa_segment = [signa(1:r_p)(:),signa(r_m:end)(:)];
masked_1 = signa_segment(:,1).*window(window_space_1(segment(:,1)),r);
masked_2 = signa_segment(:,2).*window(window_space_2(segment(:,2)),r);
c_0 = X \ signa';
X_2 = chebyshev_design(num_samples/2+shift,p);
c = blkdiag(X_2,X_2) \ [masked_1;masked_2];
fit = blkdiag(X_2,X_2)*c;
cut = [fit(1:size(fit,1)/2),fit(end-size(fit,1)/2+1:end)];
if shift == 0;
  seam = 0;
  else
    seam = cut(:)(r_m:r_p);
  end

sew = zeros(num_samples,2);
sew(:,1) = sew(:,1) + [cut(:,1); zeros(num_samples-length(cut(:,1)),1)];
sew(:,2) = sew(:,2) + [zeros(num_samples-length(cut(:,2)),1);cut(:,2)];
stich = sum(sew,2);
%I = segment(r_m:r_p);
stich(r_m:r_p)= stich(r_m:r_p);
%plot(max(diff(cut)))
hold on;
%plot(x,signa)
p1 = plot(x,signa,'LineWidth',1,'DisplayName','Data');
p2 = plot(x,window(window_space_1(x),r),'DisplayName', 'Left Window');
p3 = plot(x,window(window_space_2(x),r),'DisplayName', 'Right Window');
%plot(x(id1),signa(id1).*window(window_space_1(x(id1)),r));
%plot(x(id2),signa(id2).*window(window_space_2(x(id2)),r));
p4 = plot(x,X*c_0,'LineWidth',1,'DisplayName','GlobalFit');
p5 = plot(segment(:,1),X_2*c(1:floor(length(c)/2)),'LineWidth',1.2,'DisplayName','Left Fit');
p6 = plot(segment(:,2),X_2*c(floor(length(c))/2+1:end),'LineWidth',1.2,'DisplayName','Right Fit');
p7 = plot(x,stich,'LineWidth',1.5,'DisplayName','Left and Right Fit Added');
title(sprintf('Fit on sin(pi*x/3) on [%d,%d],r=%d, Degree d=%d, Shift=%d',x(1),x(end),r,p-1,shift));
legend([p1,p2,p3,p4,p5,p6,p7]);

%plot(x(id1),window(window_space_1(x(id1)),r));
%plot(x(id2),window(window_space_1(x(id1)),r));

%%hold on;
%i = 1:N
%%for k = 0:N-1
%%plot(x,window(x,r))
%%end
