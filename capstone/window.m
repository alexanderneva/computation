function y = window(t,r)
  %% bell function from mallat wavelets pg 362
   y = zeros(size(t));
  if r==0
    y=ones(size(t));
    return
  endif
  id1 = (t >= -1) & (t < -1+r);
  %y(id1) = sin(pi/(2*r) * (t(id1) + 1));
  id2 = (t >= -1+r) & (t <= 1-r);
  y(id2) = 1;
  id3 = (t > 1-r) & (t <= 1);
  %y(id3) = sin(pi/(2*r) * (1 - t(id3)));
  %% sinc function
  %t(t==0)=1;
  %y(id3) = sin(pi/(2*r)*(1+t(id1))+pi)./(pi/(2*r).*(1+t(id1))+pi);
  %y(id3) = sin(pi/(2*r)*(1-t(id3))+pi)./(pi/(2*r).*(1-t(id3))+pi);
  %% gaussian
  %y = sqrt(2*r)*exp(-pi/(2*r)*(t).^2);
  %% gaussian times x
  %y(id1) = sqrt(e)/r*(t(id1)+1) .*exp(-1/(2*r^2)*(t(id1)+1).^2);
  %y(id3) = sqrt(e)/r*(-t(id3)+1).*exp(-1/(2*r^2)*(-t(id3)+1).^2);
  %% square sine bell
  y(id1) = sin(pi/(2*r)*(t(id1)+1)).^2;
  y(id3) = sin(pi/(2*r)*(1-t(id3))).^2;
end


