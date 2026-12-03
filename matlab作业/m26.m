clear; clc; close all;

I = imread('lena.bmp');
I = I(:,:,1);

h1 = fspecial('average', [5 5]);
J1 = imfilter(I, h1, 'replicate');

h2 = fspecial('gaussian', [5 5], 2);
J2 = imfilter(I, h2, 'replicate');

psnr1 = psnr(J1, I);
psnr2 = psnr(J2, I);

fprintf('均值滤波 PSNR = %.2f dB\n', psnr1);
fprintf('高斯滤波 PSNR = %.2f dB\n', psnr2);

figure;
subplot(1,3,1);
imshow(I);
title('原图');

subplot(1,3,2);
imshow(J1);
title(['均值滤波 PSNR=', num2str(psnr1, '%.2f'), ' dB']);

subplot(1,3,3);
imshow(J2);
title(['高斯滤波 PSNR=', num2str(psnr2, '%.2f'), ' dB']);