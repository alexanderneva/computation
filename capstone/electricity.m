data = csvread('development/data/leleccum.csv');
%periodogram(data);
data_mean = mean(data);
var(data);
factor = 8;
p = 5;
t = linspace(1,numel(data),numel(data))';
ts = t(1:factor:end);
segment = floor(numel(data)/factor);
N = segment;
basis = zeros(N,p);
k = 0:N-1;
x = linspace(-1,1,N);
nodes = cos ( pi.*(2.*k+1)/(2*N));
tnodes = nodes;
datadc = data - data_mean;
tday = reshape(t,segment,factor);
dataday = reshape(datadc,segment,factor);
data_s = data(1:factor:end);
basis(:,1) = ones(N,1);
basis(:,2) = tnodes(:);
for j=2:p-1
  basis(:,j+1)= (2.*tnodes(:).*basis(:,j) - basis(:,j-1));
end
basis(:,1) = basis(:,1)/sqrt(N);
basis(:,2:end) = basis(:,2:end)/sqrt(N/2);
for j=1:p
  basis(:,j)=basis(:,j);%.*window(tnodes,0.7)';%*(-1)^(j-1);;
end

hold on;
plot(t,datadc,'Linewidth',0.1);
cs = zeros(factor,p);
for i=1:factor
 today = dataday(:,i).*window(tnodes,0.5)';
 c = basis \ today;
 cs(i,:)=c;
 fit = basis*c;
 %plot(tday(:,i),today);
 plot(tday(:,i),fit,'LineWidth',1);
end
%hold off;
%hold on;
%for i=1:p
%  plot(tnodes,basis(:,i))
%end

