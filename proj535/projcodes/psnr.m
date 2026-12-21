function [mse, y] = psnr(B, B_hat)
    err = B - B_hat;
    mse = mean(err(:).^2);
    y = 10 * log10(255^2 / mse);
end



